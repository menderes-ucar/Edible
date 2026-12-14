import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/admin_common.dart';
import '../widgets/admin_status_chips.dart';

/// Active / past bans, plus a search box to ban someone directly.
class AdminBansPage extends StatefulWidget {
  const AdminBansPage({super.key});

  @override
  State<AdminBansPage> createState() => _AdminBansPageState();
}

class _AdminBansPageState extends State<AdminBansPage> {
  String _filter = 'active';
  int _refresh = 0;

  Future<void> _openSearch() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _UserSearchSheet(onBanned: () => setState(() => _refresh++)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Banlı kullanıcılar')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openSearch,
        icon: const Icon(Icons.person_search_rounded),
        label: const Text('Kullanıcı ara / banla'),
      ),
      body: Column(
        children: [
          AdminStatusChips(
            value: _filter,
            options: const {'active': 'Aktif banlar', 'all': 'Geçmiş dahil'},
            onChanged: (v) => setState(() => _filter = v),
          ),
          Expanded(
            child: AdminFutureList(
              key: ValueKey('$_filter-$_refresh'),
              load: () => adminService.bans(activeOnly: _filter == 'active'),
              emptyText: 'Ban kaydı yok.',
              itemBuilder: (context, row, reload) {
                final active = row['is_active'] == true;
                final expires = row['expires_at'];
                return AdminCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(row['user_name']?.toString() ?? 'Kullanıcı',
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                          ),
                          AdminChip(active ? 'AKTİF' : 'BİTTİ', dark: !active),
                        ],
                      ),
                      if ((row['email']?.toString() ?? '').isNotEmpty)
                        Text(row['email'].toString(), style: const TextStyle(fontSize: 12)),
                      const SizedBox(height: 8),
                      Text('Sebep: ${row['reason']}'),
                      const SizedBox(height: 6),
                      Text(
                        'Başlangıç: ${adminDate(row['banned_at'])}\n'
                        'Bitiş: ${expires == null ? 'Kalıcı' : adminDate(expires)}\n'
                        'Banlayan: ${row['banned_by_name'] ?? '-'}'
                        '${row['lifted_at'] != null ? '\nKaldırıldı: ${adminDate(row['lifted_at'])}' : ''}',
                        style: const TextStyle(fontSize: 12, height: 1.4),
                      ),
                      if (active) ...[
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                          onPressed: () async {
                            final reason = await askReason(
                              context,
                              title: 'Ban kaldırılsın mı?',
                              confirmLabel: 'Banı kaldır',
                              message: 'Banla birlikte gizlenen gönderiler de geri açılır.',
                            );
                            if (reason == null || !context.mounted) return;
                            final ok = await adminRun(
                              context,
                              () => adminService.unbanUser(row['user_id'].toString(),
                                  reason: reason.isEmpty ? null : reason),
                              success: 'Ban kaldırıldı.',
                            );
                            if (ok) await reload();
                          },
                          icon: const Icon(Icons.lock_open_rounded, size: 18),
                          label: const Text('Banı kaldır'),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _UserSearchSheet extends StatefulWidget {
  const _UserSearchSheet({required this.onBanned});
  final VoidCallback onBanned;

  @override
  State<_UserSearchSheet> createState() => _UserSearchSheetState();
}

class _UserSearchSheetState extends State<_UserSearchSheet> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<AdminRowAlias> _results = const [];
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () => _search(value));
  }

  Future<void> _search(String value) async {
    final q = value.trim();
    if (q.length < 3) {
      setState(() {
        _results = const [];
        _error = null;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final rows = await adminService.searchUsers(q);
      if (!mounted) return;
      setState(() {
        _results = rows;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = adminError(e);
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * .75,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                controller: _controller,
                autofocus: true,
                onChanged: _onChanged,
                decoration: const InputDecoration(
                  labelText: 'İsim veya e-posta (en az 3 harf)',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            if (_loading) const LinearProgressIndicator(),
            if (_error != null)
              Padding(padding: const EdgeInsets.all(16), child: Text(_error!)),
            Expanded(
              child: ListView.builder(
                itemCount: _results.length,
                itemBuilder: (context, i) {
                  final u = _results[i];
                  final banned = u['is_banned'] == true;
                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person_outline)),
                    title: Text(u['user_name']?.toString() ?? 'Kullanıcı'),
                    subtitle: Text(u['email']?.toString() ?? ''),
                    trailing: banned
                        ? const AdminChip('BANLI', dark: true)
                        : FilledButton(
                            style: FilledButton.styleFrom(minimumSize: const Size(80, 40)),
                            onPressed: () async {
                              final ok = await showBanDialog(
                                context,
                                userId: u['user_id'].toString(),
                                userName: u['user_name']?.toString() ?? 'Kullanıcı',
                              );
                              if (ok && mounted) {
                                widget.onBanned();
                                Navigator.pop(context);
                              }
                            },
                            child: const Text('Banla'),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef AdminRowAlias = Map<String, dynamic>;
