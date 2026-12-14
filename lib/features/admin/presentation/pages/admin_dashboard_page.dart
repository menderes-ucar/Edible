import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/admin_common.dart';
import 'admin_audit_page.dart';
import 'admin_bans_page.dart';
import 'admin_images_page.dart';
import 'admin_post_reports_page.dart';
import 'admin_suggestions_page.dart';
import 'admin_user_reports_page.dart';

/// Entry point of the admin area. Access is verified on the server (is_admin);
/// non-admins only see a "no permission" message.
class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  late Future<_DashboardData> _future = _load();

  Future<_DashboardData> _load() async {
    final isAdmin = await adminService.isAdmin();
    if (!isAdmin) return const _DashboardData(isAdmin: false, counts: {});
    return _DashboardData(isAdmin: true, counts: await adminService.counts());
  }

  Future<void> _open(Widget page) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
    if (mounted) setState(() => _future = _load());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin paneli')),
      body: FutureBuilder<_DashboardData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(adminError(snapshot.error!), textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(minimumSize: const Size(140, 46)),
                      onPressed: () => setState(() => _future = _load()),
                      child: const Text('Tekrar dene'),
                    ),
                  ],
                ),
              ),
            );
          }
          final data = snapshot.data!;
          if (!data.isAdmin) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text('Bu bölüm için yetkiniz yok.', textAlign: TextAlign.center),
              ),
            );
          }
          int c(String key) => data.counts[key] ?? 0;
          final tiles = <_Tile>[
            _Tile(Icons.person_off_rounded, 'Kullanıcı şikayetleri', c('user_reports'),
                () => _open(const AdminUserReportsPage())),
            _Tile(Icons.flag_rounded, 'Şikayet edilen gönderiler', c('post_reports'),
                () => _open(const AdminPostReportsPage())),
            _Tile(Icons.photo_library_rounded, 'Paylaşılan görseller', null,
                () => _open(const AdminImagesPage())),
            _Tile(Icons.add_a_photo_rounded, 'Fotoğraf önerileri', c('photo_suggestions'),
                () => _open(const AdminSuggestionsPage(initialTab: 0))),
            _Tile(Icons.add_location_alt_rounded, 'Mekan önerileri', c('place_suggestions'),
                () => _open(const AdminSuggestionsPage(initialTab: 1))),
            _Tile(Icons.report_problem_rounded, 'Mekan şikayetleri', c('content_reports'),
                () => _open(const AdminSuggestionsPage(initialTab: 2))),
            _Tile(Icons.gavel_rounded, 'Banlı kullanıcılar', c('active_bans'),
                () => _open(const AdminBansPage())),
            _Tile(Icons.history_rounded, 'İşlem geçmişi', null,
                () => _open(const AdminAuditPage())),
          ];
          return RefreshIndicator(
            onRefresh: () async {
              setState(() => _future = _load());
              await _future;
            },
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                const Text(
                  'Bekleyen işler',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                const SizedBox(height: 12),
                for (final tile in tiles) ...[
                  _TileCard(tile: tile),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DashboardData {
  const _DashboardData({required this.isAdmin, required this.counts});
  final bool isAdmin;
  final Map<String, int> counts;
}

class _Tile {
  const _Tile(this.icon, this.title, this.count, this.onTap);
  final IconData icon;
  final String title;
  final int? count;
  final VoidCallback onTap;
}

class _TileCard extends StatelessWidget {
  const _TileCard({required this.tile});
  final _Tile tile;

  @override
  Widget build(BuildContext context) {
    final count = tile.count;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: tile.onTap,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(tile.icon, color: Colors.black),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(tile.title,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              ),
              if (count != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: count > 0 ? AppColors.primaryDark : AppColors.surfaceDeep,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$count',
                    style: TextStyle(
                      color: count > 0 ? Colors.white : Colors.black,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
