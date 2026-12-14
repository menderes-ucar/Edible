import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';
import '../widgets/admin_status_chips.dart';

/// Reported users: review the reason, then ban, resolve or dismiss.
class AdminUserReportsPage extends StatefulWidget {
  const AdminUserReportsPage({super.key});

  @override
  State<AdminUserReportsPage> createState() => _AdminUserReportsPageState();
}

class _AdminUserReportsPageState extends State<AdminUserReportsPage> {
  String _status = 'open';

  static const _options = {
    'open': 'Açık',
    'resolved': 'Çözüldü',
    'dismissed': 'Reddedildi',
    'all': 'Tümü',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kullanıcı şikayetleri')),
      body: Column(
        children: [
          AdminStatusChips(
            value: _status,
            options: _options,
            onChanged: (v) => setState(() => _status = v),
          ),
          Expanded(
            child: AdminFutureList(
              key: ValueKey(_status),
              load: () => adminService.userReports(status: _status),
              emptyText: 'Bu durumda şikayet yok.',
              itemBuilder: (context, row, reload) => _ReportCard(row: row, reload: reload),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.row, required this.reload});
  final Map<String, dynamic> row;
  final Future<void> Function() reload;

  @override
  Widget build(BuildContext context) {
    final id = row['id'].toString();
    final reportedId = row['reported_user_id'].toString();
    final reportedName = row['reported_name']?.toString() ?? 'Kullanıcı';
    final isOpen = row['status'] == 'open' || row['status'] == 'reviewing';
    final banned = row['reported_is_banned'] == true;
    final details = row['details']?.toString().trim() ?? '';

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: (row['reported_avatar_url']?.toString().isNotEmpty ?? false)
                    ? NetworkImage(row['reported_avatar_url'].toString())
                    : null,
                child: (row['reported_avatar_url']?.toString().isNotEmpty ?? false)
                    ? null
                    : const Icon(Icons.person_outline),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(reportedName,
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                    if ((row['reported_email']?.toString() ?? '').isNotEmpty)
                      Text(row['reported_email'].toString(),
                          style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
              if (banned) const AdminChip('BANLI', dark: true),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              AdminChip(row['reason'].toString()),
              AdminChip('${row['reported_total_reports']} şikayet', dark: true),
            ],
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(details),
          ],
          const SizedBox(height: 10),
          Text(
            'Şikayet eden: ${row['reporter_name']} • ${adminDate(row['created_at'])}',
            style: const TextStyle(fontSize: 12),
          ),
          if (isOpen) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (!banned)
                  FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                    onPressed: () async {
                      final ok = await showBanDialog(context,
                          userId: reportedId, userName: reportedName);
                      if (ok) await reload();
                    },
                    icon: const Icon(Icons.gavel_rounded, size: 18),
                    label: const Text('Banla'),
                  ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () async {
                    final note = await askReason(context,
                        title: 'Şikayet çözüldü olarak işaretlensin mi?',
                        confirmLabel: 'Çözüldü');
                    if (note == null || !context.mounted) return;
                    final ok = await adminRun(
                      context,
                      () => adminService.resolveUserReport(id, 'resolved', note: note),
                      success: 'Şikayet çözüldü.',
                    );
                    if (ok) await reload();
                  },
                  child: const Text('Çözüldü'),
                ),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () async {
                    final note = await askReason(context,
                        title: 'Şikayet reddedilsin mi?',
                        confirmLabel: 'Reddet',
                        message: 'Şikayet haksız bulundu, işlem yapılmayacak.');
                    if (note == null || !context.mounted) return;
                    final ok = await adminRun(
                      context,
                      () => adminService.resolveUserReport(id, 'dismissed', note: note),
                      success: 'Şikayet reddedildi.',
                    );
                    if (ok) await reload();
                  },
                  child: const Text('Reddet'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
