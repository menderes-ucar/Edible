import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';

enum SuggestionResult { ok, invalid, duplicate, rateLimited, banned, failed }

enum PhotoSuggestionResult { ok, invalid, rateLimited, banned, notFound, failed }

class BanStatus {
  const BanStatus({required this.reason, this.expiresAt});
  final String reason;
  final DateTime? expiresAt;
}

enum ReportIssueResult { ok, invalid, rateLimited, failed }

enum ReportReason {
  wrongInfo('wrong_info'),
  closed('closed'),
  ownerRequest('owner_request'),
  inappropriate('inappropriate'),
  other('other');

  const ReportReason(this.code);
  final String code;
}

/// Calls the place-suggestion and listing-report RPCs. Validation, rate limits
/// and moderation rules live on the server (migration 20261017000001).
class SuggestionsService {
  const SuggestionsService();

  SupabaseClient get _client {
    final client = SupabaseService.client;
    if (client == null) throw StateError('Supabase is not ready.');
    return client;
  }

  Future<SuggestionResult> submit({
    required String name,
    required String city,
    required String country,
    required String category,
    String? note,
    String? website,
  }) async {
    try {
      final status = await _client.rpc('submit_place_suggestion', params: {
        'p_name': name,
        'p_city': city,
        'p_country': country,
        'p_category': category,
        'p_note': note,
        'p_website': website,
      });
      return switch (status?.toString()) {
        'ok' => SuggestionResult.ok,
        'invalid' => SuggestionResult.invalid,
        'duplicate' => SuggestionResult.duplicate,
        'rate_limited' => SuggestionResult.rateLimited,
        'banned' => SuggestionResult.banned,
        _ => SuggestionResult.failed,
      };
    } catch (_) {
      return SuggestionResult.failed;
    }
  }

  /// Active ban of the signed-in user, or null.
  Future<BanStatus?> myBanStatus() async {
    try {
      if (_client.auth.currentUser == null) return null;
      final rows = await _client.rpc('get_my_ban_status');
      final list = (rows as List?) ?? const [];
      if (list.isEmpty || list.first is! Map) return null;
      final map = Map<String, dynamic>.from(list.first as Map);
      return BanStatus(
        reason: map['reason']?.toString() ?? '',
        expiresAt: DateTime.tryParse(map['expires_at']?.toString() ?? '')?.toLocal(),
      );
    } catch (_) {
      return null;
    }
  }

  /// Uploads a photo to suggestions/<uid>/... and registers it for review.
  /// Nothing is shown to other users until an admin approves it.
  Future<PhotoSuggestionResult> submitPhoto({
    required String contentId,
    required Uint8List bytes,
    String? caption,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) return PhotoSuggestionResult.failed;
    final path =
        'suggestions/${user.id}/${contentId}_${DateTime.now().microsecondsSinceEpoch}.jpg';
    try {
      await _client.storage.from('edible-content-images').uploadBinary(
            path,
            bytes,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: false,
              cacheControl: '31536000',
            ),
          );
    } catch (_) {
      // A storage policy violation here is how a ban shows up on upload.
      final ban = await myBanStatus();
      return ban != null ? PhotoSuggestionResult.banned : PhotoSuggestionResult.failed;
    }
    try {
      final status = await _client.rpc('submit_place_photo_suggestion', params: {
        'p_content_id': contentId,
        'p_storage_path': path,
        'p_caption': caption,
      });
      final result = switch (status?.toString()) {
        'ok' => PhotoSuggestionResult.ok,
        'invalid' => PhotoSuggestionResult.invalid,
        'rate_limited' => PhotoSuggestionResult.rateLimited,
        'banned' => PhotoSuggestionResult.banned,
        'not_found' => PhotoSuggestionResult.notFound,
        _ => PhotoSuggestionResult.failed,
      };
      if (result != PhotoSuggestionResult.ok) {
        await _discard(path);
      }
      return result;
    } catch (_) {
      await _discard(path);
      return PhotoSuggestionResult.failed;
    }
  }

  Future<void> _discard(String path) async {
    try {
      await _client.storage.from('edible-content-images').remove([path]);
    } catch (_) {}
  }

  Future<ReportIssueResult> reportIssue({
    required String contentId,
    required String contentTitle,
    required ReportReason reason,
    String? details,
  }) async {
    try {
      final status = await _client.rpc('report_content_issue', params: {
        'p_content_id': contentId,
        'p_content_title': contentTitle,
        'p_reason': reason.code,
        'p_details': details,
      });
      return switch (status?.toString()) {
        'ok' => ReportIssueResult.ok,
        'invalid' => ReportIssueResult.invalid,
        'rate_limited' => ReportIssueResult.rateLimited,
        _ => ReportIssueResult.failed,
      };
    } catch (_) {
      return ReportIssueResult.failed;
    }
  }
}
