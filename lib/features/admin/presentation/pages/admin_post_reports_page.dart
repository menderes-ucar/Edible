import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';
import '../widgets/admin_status_chips.dart';

/// Reported community posts/images, grouped per post.
class AdminPostReportsPage extends StatefulWidget {
  const AdminPostReportsPage({super.key});

  @override
  State<AdminPostReportsPage> createState() => _AdminPostReportsPageState();
}

class _AdminPostReportsPageState extends State<AdminPostReportsPage> {
  String _status = 'open';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Şikayet edilen gönderiler')),
      body: Column(
        children: [
          AdminStatusChips(
            value: _status,
            options: const {
              'open': 'Açık',
              'resolved': 'Kaldırıldı',
              'dismissed': 'Reddedildi',
              'all': 'Tümü',
            },
            onChanged: (v) => setState(() => _status = v),
          ),
          Expanded(
            child: AdminFutureList(
              key: ValueKey(_status),
              load: () => adminService.postReports(status: _status),
              emptyText: 'Bu durumda şikayet edilen gönderi yok.',
              itemBuilder: (context, row, reload) => _PostReportCard(row: row, reload: reload),
            ),
          ),
        ],
      ),
    );
  }
}

class _PostReportCard extends StatelessWidget {
  const _PostReportCard({required this.row, required this.reload});
  final Map<String, dynamic> row;
  final Future<void> Function() reload;

  List<String> _list(dynamic v) =>
      (v as List? ?? const []).map((e) => e.toString()).toList();

  @override
  Widget build(BuildContext context) {
    final postId = row['post_id'].toString();
    final ownerId = row['owner_id'].toString();
    final ownerName = row['owner_name']?.toString() ?? 'Kullanıcı';
    final paths = _list(row['image_paths']);
    final imageIds = _list(row['image_ids']);
    final reasons = _list(row['reasons']);
    final details = _list(row['details']).where((e) => e.trim().isNotEmpty).toList();
    final caption = row['caption']?.toString().trim() ?? '';
    final hidden = row['is_hidden'] == true;
    final ownerBanned = row['owner_is_banned'] == true;

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(ownerName,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              ),
              if (hidden) const AdminChip('GİZLİ', dark: true),
              if (ownerBanned) ...[
                const SizedBox(width: 6),
                const AdminChip('BANLI', dark: true),
              ],
            ],
          ),
          const SizedBox(height: 10),
          if (paths.isNotEmpty)
            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: paths.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) => Stack(
                  children: [
                    AdminImage(
                      url: adminService.communityImageUrl(paths[i]),
                      height: 170,
                      width: 170,
                    ),
                    if (i < imageIds.length)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Material(
                          color: Colors.black87,
                          shape: const CircleBorder(),
                          child: IconButton(
                            tooltip: 'Bu görseli sil',
                            visualDensity: VisualDensity.compact,
                            color: Colors.white,
                            icon: const Icon(Icons.delete_outline_rounded, size: 20),
                            onPressed: () async {
                              final reason = await askReason(
                                context,
                                title: 'Görsel silinsin mi?',
                                confirmLabel: 'Sil',
                                message: 'Dosya kalıcı olarak silinir, kullanıcıya bildirim gider.',
                              );
                              if (reason == null || !context.mounted) return;
                              final ok = await adminRun(
                                context,
                                () => adminService.deletePostImage(imageIds[i], reason: reason),
                                success: 'Görsel silindi.',
                              );
                              if (ok) await reload();
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          if (caption.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(caption),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              AdminChip('${row['report_count']} şikayet'),
              for (final r in reasons) AdminChip(r, dark: true),
            ],
          ),
          for (final d in details.take(3))
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('“$d”', style: const TextStyle(fontSize: 13)),
            ),
          const SizedBox(height: 4),
          Text('Son şikayet: ${adminDate(row['last_reported_at'])}',
              style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                onPressed: () async {
                  final reason = await askReason(
                    context,
                    title: 'Gönderi tamamen silinsin mi?',
                    confirmLabel: 'Sil',
                    message: 'Gönderi ve tüm görselleri kalıcı olarak silinir.',
                  );
                  if (reason == null || !context.mounted) return;
                  final ok = await adminRun(
                    context,
                    () => adminService.deletePost(postId, reason: reason),
                    success: 'Gönderi silindi.',
                  );
                  if (ok) await reload();
                },
                icon: const Icon(Icons.delete_forever_rounded, size: 18),
                label: const Text('Gönderiyi sil'),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                onPressed: () async {
                  final ok = await adminRun(
                    context,
                    () => adminService.resolvePostReports(postId, 'dismiss'),
                    success: 'Şikayetler reddedildi, gönderi yayında.',
                  );
                  if (ok) await reload();
                },
                child: const Text('Şikayet haksız'),
              ),
              if (!ownerBanned)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                  onPressed: () async {
                    final ok = await showBanDialog(context,
                        userId: ownerId, userName: ownerName);
                    if (ok) await reload();
                  },
                  icon: const Icon(Icons.gavel_rounded, size: 18),
                  label: const Text('Kullanıcıyı banla'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
