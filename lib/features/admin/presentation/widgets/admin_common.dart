import 'package:flutter/material.dart';
export '../../data/admin_service.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/admin_service.dart';

const adminService = AdminService();

String adminDate(dynamic iso) {
  final d = DateTime.tryParse(iso?.toString() ?? '')?.toLocal();
  if (d == null) return '-';
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}.${two(d.month)}.${d.year} ${two(d.hour)}:${two(d.minute)}';
}

String adminError(Object error) {
  final text = error.toString();
  if (text.contains('admin required') || text.contains('42501')) {
    return 'Bu işlem için admin yetkisi gerekiyor.';
  }
  if (text.contains('cannot ban an admin')) return 'Bir admin banlanamaz.';
  if (text.contains('cannot ban yourself')) return 'Kendinizi banlayamazsınız.';
  if (text.contains('already reviewed')) return 'Bu kayıt zaten işlenmiş.';
  return 'İşlem başarısız oldu. Lütfen tekrar deneyin.';
}

void adminSnack(BuildContext context, String message) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Runs [action], shows [success] or the error, and returns whether it worked.
Future<bool> adminRun(
  BuildContext context,
  Future<void> Function() action, {
  required String success,
}) async {
  try {
    await action();
    adminSnack(context, success);
    return true;
  } catch (error) {
    adminSnack(context, adminError(error));
    return false;
  }
}

/// Confirmation + optional reason. Returns null when cancelled, otherwise the
/// (possibly empty) reason text.
Future<String?> askReason(
  BuildContext context, {
  required String title,
  required String confirmLabel,
  String hint = 'Sebep (isteğe bağlı)',
  bool required = false,
  String? message,
}) {
  final controller = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (dialogContext) {
      String? error;
      return StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (message != null) ...[
                Text(message),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: controller,
                maxLines: 3,
                maxLength: 500,
                decoration: InputDecoration(labelText: hint, errorText: error),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(110, 46)),
              onPressed: () {
                final text = controller.text.trim();
                if (required && text.length < 3) {
                  setState(() => error = 'En az 3 karakter yazın.');
                  return;
                }
                Navigator.pop(dialogContext, text);
              },
              child: Text(confirmLabel),
            ),
          ],
        ),
      );
    },
  );
}

/// Ban dialog (reason + duration + hide posts). Returns true when a ban was applied.
Future<bool> showBanDialog(
  BuildContext context, {
  required String userId,
  required String userName,
}) async {
  final reason = TextEditingController();
  int? days = 7;
  bool hidePosts = true;
  String? error;

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text('$userName banlansın mı?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Banlı kullanıcı gönderi paylaşamaz, mesaj atamaz ve öneri gönderemez.',
              ),
              const SizedBox(height: 14),
              TextField(
                controller: reason,
                maxLines: 3,
                maxLength: 500,
                decoration: InputDecoration(
                  labelText: 'Ban sebebi (kullanıcıya gösterilir)',
                  errorText: error,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int?>(
                value: days,
                decoration: const InputDecoration(labelText: 'Süre'),
                items: const [
                  DropdownMenuItem(value: 1, child: Text('1 gün')),
                  DropdownMenuItem(value: 7, child: Text('7 gün')),
                  DropdownMenuItem(value: 30, child: Text('30 gün')),
                  DropdownMenuItem(value: null, child: Text('Kalıcı')),
                ],
                onChanged: (v) => setState(() => days = v),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Gönderilerini gizle'),
                value: hidePosts,
                onChanged: (v) => setState(() => hidePosts = v),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(110, 46)),
            onPressed: () {
              if (reason.text.trim().length < 3) {
                setState(() => error = 'En az 3 karakter yazın.');
                return;
              }
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Banla'),
          ),
        ],
      ),
    ),
  );

  if (confirmed != true || !context.mounted) return false;
  return adminRun(
    context,
    () => adminService.banUser(
      userId: userId,
      reason: reason.text.trim(),
      days: days,
      hidePosts: hidePosts,
    ),
    success: '$userName banlandı.',
  );
}

/// Loads rows, supports pull-to-refresh and shows empty / error states.
class AdminFutureList extends StatefulWidget {
  const AdminFutureList({
    required this.load,
    required this.itemBuilder,
    this.emptyText = 'Kayıt yok.',
    this.onChanged,
    super.key,
  });

  final Future<List<AdminRow>> Function() load;
  final Widget Function(BuildContext context, AdminRow row, Future<void> Function() reload)
      itemBuilder;
  final String emptyText;
  final VoidCallback? onChanged;

  @override
  State<AdminFutureList> createState() => AdminFutureListState();
}

class AdminFutureListState extends State<AdminFutureList> {
  late Future<List<AdminRow>> _future = widget.load();

  @override
  void didUpdateWidget(covariant AdminFutureList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.load != widget.load) _future = widget.load();
  }

  Future<void> reload() async {
    setState(() => _future = widget.load());
    widget.onChanged?.call();
    try {
      await _future;
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<AdminRow>>(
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
                    onPressed: reload,
                    child: const Text('Tekrar dene'),
                  ),
                ],
              ),
            ),
          );
        }
        final rows = snapshot.data ?? const <AdminRow>[];
        return RefreshIndicator(
          onRefresh: reload,
          child: rows.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 120),
                    Center(child: Text(widget.emptyText)),
                  ],
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
                  itemCount: rows.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) =>
                      widget.itemBuilder(context, rows[i], reload),
                ),
        );
      },
    );
  }
}

class AdminCard extends StatelessWidget {
  const AdminCard({required this.child, this.padding = const EdgeInsets.all(14), super.key});
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: child,
      );
}

class AdminChip extends StatelessWidget {
  const AdminChip(this.text, {this.dark = false, super.key});
  final String text;
  final bool dark;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(
          color: dark ? AppColors.primaryDark : AppColors.primary,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: dark ? Colors.white : Colors.black,
            fontSize: 11,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
}

/// Tappable image that opens full screen.
class AdminImage extends StatelessWidget {
  const AdminImage({required this.url, this.height = 150, this.width, super.key});
  final String url;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showDialog<void>(
        context: context,
        builder: (_) => Dialog(
          backgroundColor: Colors.black,
          insetPadding: const EdgeInsets.all(12),
          child: InteractiveViewer(
            child: Image.network(url, fit: BoxFit.contain),
          ),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: height,
          width: width,
          child: Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const ColoredBox(
              color: AppColors.surfaceDeep,
              child: Center(child: Icon(Icons.broken_image_outlined)),
            ),
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : const ColoredBox(
                    color: AppColors.surfaceStrong,
                    child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                  ),
          ),
        ),
      ),
    );
  }
}

String reasonLabel(String code) => switch (code) {
      'wrong_info' => 'Yanlış bilgi',
      'closed' => 'Mekan kapalı',
      'owner_request' => 'İşletme sahibi talebi',
      'inappropriate' => 'Uygunsuz içerik',
      'other' => 'Diğer',
      _ => code,
    };
