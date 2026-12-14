import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';
import '../widgets/admin_status_chips.dart';

/// Every image users shared in the community (newest first). Admins can delete
/// a single image or the whole post, or ban the owner.
class AdminImagesPage extends StatefulWidget {
  const AdminImagesPage({super.key});

  @override
  State<AdminImagesPage> createState() => _AdminImagesPageState();
}

class _AdminImagesPageState extends State<AdminImagesPage> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Paylaşılan görseller')),
      body: Column(
        children: [
          AdminStatusChips(
            value: _filter,
            options: const {'all': 'Tümü', 'hidden': 'Gizli olanlar'},
            onChanged: (v) => setState(() => _filter = v),
          ),
          Expanded(
            child: AdminFutureList(
              key: ValueKey(_filter),
              load: () => adminService.images(onlyHidden: _filter == 'hidden'),
              emptyText: 'Görsel yok.',
              itemBuilder: (context, row, reload) => _ImageCard(row: row, reload: reload),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageCard extends StatelessWidget {
  const _ImageCard({required this.row, required this.reload});
  final Map<String, dynamic> row;
  final Future<void> Function() reload;

  @override
  Widget build(BuildContext context) {
    final ownerName = row['owner_name']?.toString() ?? 'Kullanıcı';
    final caption = row['caption']?.toString().trim() ?? '';
    final reports = (row['report_count'] as num?)?.toInt() ?? 0;

    return AdminCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdminImage(
            url: adminService.communityImageUrl(row['storage_path'].toString()),
            height: 220,
            width: double.infinity,
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(ownerName,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
              ),
              if (row['is_hidden'] == true) const AdminChip('GİZLİ', dark: true),
              if (reports > 0) ...[
                const SizedBox(width: 6),
                AdminChip('$reports şikayet'),
              ],
            ],
          ),
          if (caption.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(caption),
          ],
          const SizedBox(height: 4),
          Text(adminDate(row['created_at']), style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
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
                    () => adminService.deletePostImage(row['image_id'].toString(), reason: reason),
                    success: 'Görsel silindi.',
                  );
                  if (ok) await reload();
                },
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text('Görseli sil'),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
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
                    () => adminService.deletePost(row['post_id'].toString(), reason: reason),
                    success: 'Gönderi silindi.',
                  );
                  if (ok) await reload();
                },
                child: const Text('Gönderiyi sil'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                onPressed: () async {
                  final ok = await showBanDialog(context,
                      userId: row['owner_id'].toString(), userName: ownerName);
                  if (ok) await reload();
                },
                icon: const Icon(Icons.gavel_rounded, size: 18),
                label: const Text('Banla'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
