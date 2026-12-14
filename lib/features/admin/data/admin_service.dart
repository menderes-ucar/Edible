import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';

typedef AdminRow = Map<String, dynamic>;

/// Thin client for the admin_* RPCs (see migration 20261214000001).
///
/// Security note: this class only calls the server. Every RPC re-checks on the
/// server that the caller is in `admin_users`, so hiding the UI is a convenience,
/// not the protection.
class AdminService {
  const AdminService();

  static const communityBucket = 'edible-community';
  static const contentBucket = 'edible-content-images';

  SupabaseClient get _client {
    final client = SupabaseService.client;
    if (client == null) throw StateError('Supabase hazır değil.');
    return client;
  }

  Future<bool> isAdmin() async {
    try {
      final client = SupabaseService.client;
      if (client == null || client.auth.currentUser == null) return false;
      return (await client.rpc('is_admin')) == true;
    } catch (_) {
      return false;
    }
  }

  List<AdminRow> _rows(dynamic data) => (data as List? ?? const [])
      .whereType<Map>()
      .map((e) => Map<String, dynamic>.from(e))
      .toList(growable: false);

  Future<Map<String, int>> counts() async {
    final data = await _client.rpc('admin_get_dashboard_counts');
    final map = Map<String, dynamic>.from(data as Map);
    return map.map((k, v) => MapEntry(k, (v as num?)?.toInt() ?? 0));
  }

  // ---- user reports + bans -------------------------------------------------
  Future<List<AdminRow>> userReports({String status = 'open', int offset = 0}) async =>
      _rows(await _client.rpc('admin_list_user_reports',
          params: {'p_status': status, 'p_limit': 50, 'p_offset': offset}));

  Future<void> resolveUserReport(String id, String status, {String? note}) =>
      _client.rpc('admin_resolve_user_report',
          params: {'p_report_id': id, 'p_status': status, 'p_note': note});

  Future<void> banUser({
    required String userId,
    required String reason,
    int? days,
    bool hidePosts = true,
  }) =>
      _client.rpc('admin_ban_user', params: {
        'p_user_id': userId,
        'p_reason': reason,
        'p_duration_days': days,
        'p_hide_posts': hidePosts,
      });

  Future<void> unbanUser(String userId, {String? reason}) => _client
      .rpc('admin_unban_user', params: {'p_user_id': userId, 'p_reason': reason});

  Future<List<AdminRow>> bans({bool activeOnly = true}) async => _rows(
      await _client.rpc('admin_list_bans', params: {'p_active_only': activeOnly}));

  Future<List<AdminRow>> searchUsers(String query) async =>
      _rows(await _client.rpc('admin_search_users', params: {'p_query': query}));

  // ---- community posts / images -------------------------------------------
  Future<List<AdminRow>> postReports({String status = 'open', int offset = 0}) async =>
      _rows(await _client.rpc('admin_list_post_reports',
          params: {'p_status': status, 'p_limit': 50, 'p_offset': offset}));

  /// action: 'dismiss' | 'hide'
  Future<void> resolvePostReports(String postId, String action, {String? note}) =>
      _client.rpc('admin_resolve_post_reports',
          params: {'p_post_id': postId, 'p_action': action, 'p_note': note});

  Future<List<AdminRow>> images({
    int offset = 0,
    String? userId,
    bool onlyHidden = false,
  }) async =>
      _rows(await _client.rpc('admin_list_images', params: {
        'p_limit': 40,
        'p_offset': offset,
        'p_user_id': userId,
        'p_only_hidden': onlyHidden,
      }));

  /// Deletes the post row on the server, then the files from storage.
  Future<void> deletePost(String postId, {String? reason}) async {
    final data = await _client
        .rpc('admin_delete_post', params: {'p_post_id': postId, 'p_reason': reason});
    final paths = (data as List? ?? const []).whereType<String>().toList();
    await _removeFiles(communityBucket, paths);
  }

  Future<void> deletePostImage(String imageId, {String? reason}) async {
    final path = await _client.rpc('admin_delete_post_image',
        params: {'p_image_id': imageId, 'p_reason': reason});
    if (path is String && path.isNotEmpty) {
      await _removeFiles(communityBucket, [path]);
    }
  }

  Future<void> _removeFiles(String bucket, List<String> paths) async {
    if (paths.isEmpty) return;
    try {
      await _client.storage.from(bucket).remove(paths);
    } catch (_) {
      // The database change already succeeded; an orphan file is harmless
      // because nothing references it any more.
    }
  }

  String communityImageUrl(String path) =>
      _client.storage.from(communityBucket).getPublicUrl(path);

  String contentImageUrl(String path) =>
      _client.storage.from(contentBucket).getPublicUrl(path);

  // ---- suggestions ---------------------------------------------------------
  Future<List<AdminRow>> placeSuggestions({String status = 'pending'}) async =>
      _rows(await _client
          .rpc('admin_list_place_suggestions', params: {'p_status': status}));

  Future<void> reviewPlaceSuggestion(String id, String status, {String? note}) =>
      _client.rpc('admin_review_place_suggestion',
          params: {'p_id': id, 'p_status': status, 'p_note': note});

  Future<List<AdminRow>> photoSuggestions({String status = 'pending'}) async =>
      _rows(await _client
          .rpc('admin_list_photo_suggestions', params: {'p_status': status}));

  Future<void> reviewPhotoSuggestion(String id,
      {required bool approve, String? note}) async {
    final path = await _client.rpc('admin_review_photo_suggestion',
        params: {'p_id': id, 'p_approve': approve, 'p_note': note});
    if (!approve && path is String && path.isNotEmpty) {
      await _removeFiles(contentBucket, [path]);
    }
  }

  // ---- place (listing) reports --------------------------------------------
  Future<List<AdminRow>> contentReports({String status = 'open'}) async =>
      _rows(await _client
          .rpc('admin_list_content_reports', params: {'p_status': status}));

  Future<void> resolveContentReport(String id, String status, {String? note}) =>
      _client.rpc('admin_resolve_content_report',
          params: {'p_id': id, 'p_status': status, 'p_note': note});

  // ---- audit ---------------------------------------------------------------
  Future<List<AdminRow>> auditLog({int offset = 0}) async => _rows(await _client
      .rpc('admin_list_audit_log', params: {'p_limit': 50, 'p_offset': offset}));
}
