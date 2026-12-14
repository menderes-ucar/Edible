import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';
import '../widgets/admin_status_chips.dart';

/// Three review queues: suggested places, suggested photos, reported listings.
class AdminSuggestionsPage extends StatelessWidget {
  const AdminSuggestionsPage({this.initialTab = 0, super.key});
  final int initialTab;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      initialIndex: initialTab.clamp(0, 2),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Öneriler ve mekan şikayetleri'),
          bottom: const TabBar(
            labelColor: Colors.black,
            indicatorColor: Colors.black,
            tabs: [
              Tab(text: 'Fotoğraflar'),
              Tab(text: 'Mekanlar'),
              Tab(text: 'Mekan şikayeti'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_PhotoTab(), _PlaceTab(), _ContentReportTab()],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- photos
class _PhotoTab extends StatefulWidget {
  const _PhotoTab();
  @override
  State<_PhotoTab> createState() => _PhotoTabState();
}

class _PhotoTabState extends State<_PhotoTab> with AutomaticKeepAliveClientMixin {
  String _status = 'pending';
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        AdminStatusChips(
          value: _status,
          options: const {
            'pending': 'Bekleyen',
            'approved': 'Onaylanan',
            'rejected': 'Reddedilen',
          },
          onChanged: (v) => setState(() => _status = v),
        ),
        Expanded(
          child: AdminFutureList(
            key: ValueKey(_status),
            load: () => adminService.photoSuggestions(status: _status),
            emptyText: 'Bu durumda fotoğraf önerisi yok.',
            itemBuilder: (context, row, reload) {
              final pending = row['status'] == 'pending';
              final caption = row['caption']?.toString().trim() ?? '';
              final note = row['reviewer_note']?.toString().trim() ?? '';
              return AdminCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AdminImage(
                      url: adminService.contentImageUrl(row['storage_path'].toString()),
                      height: 230,
                      width: double.infinity,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      row['content_title']?.toString().isNotEmpty == true
                          ? row['content_title'].toString()
                          : 'Mekan',
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    if ((row['city_name']?.toString() ?? '').isNotEmpty)
                      Text(row['city_name'].toString()),
                    if (caption.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('“$caption”'),
                    ],
                    const SizedBox(height: 6),
                    Text('Öneren: ${row['user_name']} • ${adminDate(row['created_at'])}',
                        style: const TextStyle(fontSize: 12)),
                    if (!pending && note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('Not: $note', style: const TextStyle(fontSize: 12)),
                    ],
                    if (pending) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(minimumSize: const Size(0, 46)),
                              onPressed: () async {
                                final ok = await adminRun(
                                  context,
                                  () => adminService.reviewPhotoSuggestion(
                                    row['id'].toString(),
                                    approve: true,
                                  ),
                                  success: 'Fotoğraf onaylandı, mekan galerisine eklendi.',
                                );
                                if (ok) await reload();
                              },
                              icon: const Icon(Icons.check_rounded, size: 18),
                              label: const Text('Onayla'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 46)),
                              onPressed: () async {
                                final reason = await askReason(
                                  context,
                                  title: 'Fotoğraf reddedilsin mi?',
                                  confirmLabel: 'Reddet',
                                  hint: 'Ret sebebi (kullanıcıya gösterilir)',
                                );
                                if (reason == null || !context.mounted) return;
                                final ok = await adminRun(
                                  context,
                                  () => adminService.reviewPhotoSuggestion(
                                    row['id'].toString(),
                                    approve: false,
                                    note: reason,
                                  ),
                                  success: 'Fotoğraf reddedildi ve silindi.',
                                );
                                if (ok) await reload();
                              },
                              icon: const Icon(Icons.close_rounded, size: 18),
                              label: const Text('Reddet'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- places
class _PlaceTab extends StatefulWidget {
  const _PlaceTab();
  @override
  State<_PlaceTab> createState() => _PlaceTabState();
}

class _PlaceTabState extends State<_PlaceTab> with AutomaticKeepAliveClientMixin {
  String _status = 'pending';
  @override
  bool get wantKeepAlive => true;

  static const _labels = {
    'pending': 'Bekliyor',
    'approved': 'Onaylandı',
    'rejected': 'Reddedildi',
    'published': 'Yayınlandı',
  };

  Future<void> _review(
    BuildContext context,
    Map<String, dynamic> row,
    Future<void> Function() reload,
    String status,
  ) async {
    final reject = status == 'rejected';
    final note = await askReason(
      context,
      title: switch (status) {
        'approved' => 'Öneri onaylansın mı?',
        'published' => 'Yayınlandı olarak işaretlensin mi?',
        _ => 'Öneri reddedilsin mi?',
      },
      confirmLabel: switch (status) {
        'approved' => 'Onayla',
        'published' => 'Yayınlandı',
        _ => 'Reddet',
      },
      hint: reject ? 'Ret sebebi (kullanıcıya gösterilir)' : 'Not (isteğe bağlı)',
      required: reject,
    );
    if (note == null || !context.mounted) return;
    final ok = await adminRun(
      context,
      () => adminService.reviewPlaceSuggestion(row['id'].toString(), status,
          note: note.isEmpty ? null : note),
      success: 'Öneri güncellendi.',
    );
    if (ok) await reload();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        AdminStatusChips(
          value: _status,
          options: const {
            'pending': 'Bekleyen',
            'approved': 'Onaylanan',
            'published': 'Yayınlanan',
            'rejected': 'Reddedilen',
          },
          onChanged: (v) => setState(() => _status = v),
        ),
        Expanded(
          child: AdminFutureList(
            key: ValueKey(_status),
            load: () => adminService.placeSuggestions(status: _status),
            emptyText: 'Bu durumda mekan önerisi yok.',
            itemBuilder: (context, row, reload) {
              final status = row['status'].toString();
              final note = row['note']?.toString().trim() ?? '';
              final website = row['website']?.toString().trim() ?? '';
              final reviewerNote = row['reviewer_note']?.toString().trim() ?? '';
              return AdminCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(row['name'].toString(),
                              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                        ),
                        AdminChip(_labels[status] ?? status, dark: status != 'pending'),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text([
                      row['city'],
                      if ((row['country']?.toString() ?? '').isNotEmpty) row['country'],
                    ].join(', ')),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, children: [AdminChip(row['category'].toString(), dark: true)]),
                    if (note.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(note),
                    ],
                    if (website.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      SelectableText(website, style: const TextStyle(fontSize: 12)),
                    ],
                    const SizedBox(height: 6),
                    Text('Öneren: ${row['user_name']} • ${adminDate(row['created_at'])}',
                        style: const TextStyle(fontSize: 12)),
                    if (reviewerNote.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('Not: $reviewerNote', style: const TextStyle(fontSize: 12)),
                    ],
                    if (status == 'pending' || status == 'approved') ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (status == 'pending')
                            FilledButton(
                              style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                              onPressed: () => _review(context, row, reload, 'approved'),
                              child: const Text('Onayla'),
                            ),
                          if (status == 'approved')
                            FilledButton(
                              style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                              onPressed: () => _review(context, row, reload, 'published'),
                              child: const Text('Yayınlandı'),
                            ),
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                            onPressed: () => _review(context, row, reload, 'rejected'),
                            child: const Text('Reddet'),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- listing reports
class _ContentReportTab extends StatefulWidget {
  const _ContentReportTab();
  @override
  State<_ContentReportTab> createState() => _ContentReportTabState();
}

class _ContentReportTabState extends State<_ContentReportTab>
    with AutomaticKeepAliveClientMixin {
  String _status = 'open';
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Column(
      children: [
        AdminStatusChips(
          value: _status,
          options: const {
            'open': 'Açık',
            'resolved': 'Çözüldü',
            'dismissed': 'Reddedildi',
          },
          onChanged: (v) => setState(() => _status = v),
        ),
        Expanded(
          child: AdminFutureList(
            key: ValueKey(_status),
            load: () => adminService.contentReports(status: _status),
            emptyText: 'Bu durumda mekan şikayeti yok.',
            itemBuilder: (context, row, reload) {
              final open = row['status'] == 'open' || row['status'] == 'reviewing';
              final details = row['details']?.toString().trim() ?? '';
              return AdminCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row['content_title']?.toString().isNotEmpty == true
                          ? row['content_title'].toString()
                          : 'Mekan',
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 8),
                    AdminChip(reasonLabel(row['reason'].toString())),
                    if (details.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(details),
                    ],
                    const SizedBox(height: 6),
                    SelectableText('İçerik ID: ${row['content_id']}',
                        style: const TextStyle(fontSize: 11)),
                    Text('Şikayet eden: ${row['user_name']} • ${adminDate(row['created_at'])}',
                        style: const TextStyle(fontSize: 12)),
                    if (open) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FilledButton(
                            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                            onPressed: () async {
                              final note = await askReason(context,
                                  title: 'Şikayet çözüldü mü?', confirmLabel: 'Çözüldü');
                              if (note == null || !context.mounted) return;
                              final ok = await adminRun(
                                context,
                                () => adminService.resolveContentReport(
                                    row['id'].toString(), 'resolved',
                                    note: note),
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
                                  title: 'Şikayet reddedilsin mi?', confirmLabel: 'Reddet');
                              if (note == null || !context.mounted) return;
                              final ok = await adminRun(
                                context,
                                () => adminService.resolveContentReport(
                                    row['id'].toString(), 'dismissed',
                                    note: note),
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
            },
          ),
        ),
      ],
    );
  }
}
