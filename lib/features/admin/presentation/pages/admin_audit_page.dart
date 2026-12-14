import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';

/// Read-only history of every admin action.
class AdminAuditPage extends StatelessWidget {
  const AdminAuditPage({super.key});

  static const _actions = {
    'ban_user': 'Kullanıcı banlandı',
    'unban_user': 'Ban kaldırıldı',
    'delete_post': 'Gönderi silindi',
    'delete_post_image': 'Görsel silindi',
    'post_reports_dismiss': 'Gönderi şikayeti reddedildi',
    'post_reports_hide': 'Gönderi gizlendi',
    'user_report_resolved': 'Kullanıcı şikayeti çözüldü',
    'user_report_dismissed': 'Kullanıcı şikayeti reddedildi',
    'photo_suggestion_approved': 'Fotoğraf onaylandı',
    'photo_suggestion_rejected': 'Fotoğraf reddedildi',
    'place_suggestion_approved': 'Mekan önerisi onaylandı',
    'place_suggestion_rejected': 'Mekan önerisi reddedildi',
    'place_suggestion_published': 'Mekan önerisi yayınlandı',
    'content_report_resolved': 'Mekan şikayeti çözüldü',
    'content_report_dismissed': 'Mekan şikayeti reddedildi',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İşlem geçmişi')),
      body: AdminFutureList(
        load: () => adminService.auditLog(),
        emptyText: 'Henüz kayıtlı işlem yok.',
        itemBuilder: (context, row, reload) {
          final details = row['details'];
          final lines = <String>[];
          if (details is Map) {
            details.forEach((k, v) {
              if (v != null && v.toString().trim().isNotEmpty) lines.add('$k: $v');
            });
          }
          final action = row['action'].toString();
          return AdminCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_actions[action] ?? action,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                const SizedBox(height: 4),
                Text('${row['admin_name'] ?? '-'} • ${adminDate(row['created_at'])}',
                    style: const TextStyle(fontSize: 12)),
                if (lines.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(lines.join('\n'), style: const TextStyle(fontSize: 12, height: 1.4)),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
