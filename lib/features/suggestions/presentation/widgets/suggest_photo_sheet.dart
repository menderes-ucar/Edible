import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../core/router/app_routes.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/suggestions_service.dart';

bool _isTr(BuildContext context) =>
    Localizations.localeOf(context).languageCode == 'tr';

/// "Suggest a photo" for an existing place. The photo is reviewed by an admin
/// before it appears in the place gallery.
Future<void> showSuggestPhotoSheet(
  BuildContext context, {
  required String contentId,
  required String contentTitle,
}) async {
  final auth = context.read<AuthProvider>();
  if (!auth.isAuthenticated) {
    context.push(AppRoutes.loginFor(AppRoutes.contentDetail(contentId)));
    return;
  }
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _SuggestPhotoSheet(contentId: contentId, contentTitle: contentTitle),
  );
}

class _SuggestPhotoSheet extends StatefulWidget {
  const _SuggestPhotoSheet({required this.contentId, required this.contentTitle});
  final String contentId;
  final String contentTitle;

  @override
  State<_SuggestPhotoSheet> createState() => _SuggestPhotoSheetState();
}

class _SuggestPhotoSheetState extends State<_SuggestPhotoSheet> {
  static const _service = SuggestionsService();
  final _picker = ImagePicker();
  final _caption = TextEditingController();
  Uint8List? _bytes;
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _caption.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 82,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.length > 6 * 1024 * 1024) {
        setState(() => _error = _isTr(context)
            ? 'Fotoğraf çok büyük (en fazla 6 MB).'
            : 'Photo is too large (max 6 MB).');
        return;
      }
      setState(() {
        _bytes = bytes;
        _error = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _error = _isTr(context)
          ? 'Fotoğraf seçilemedi.'
          : 'Could not pick the photo.');
    }
  }

  Future<void> _send() async {
    final bytes = _bytes;
    if (bytes == null || _sending) return;
    final tr = _isTr(context);
    setState(() {
      _sending = true;
      _error = null;
    });
    final result = await _service.submitPhoto(
      contentId: widget.contentId,
      bytes: bytes,
      caption: _caption.text.trim().isEmpty ? null : _caption.text.trim(),
    );
    if (!mounted) return;
    switch (result) {
      case PhotoSuggestionResult.ok:
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(tr
              ? 'Teşekkürler! Fotoğrafınız incelendikten sonra yayınlanacak.'
              : 'Thanks! Your photo will be published after review.'),
        ));
        return;
      case PhotoSuggestionResult.banned:
        _error = tr
            ? 'Hesabınız kısıtlandığı için fotoğraf öneremezsiniz.'
            : 'Your account is restricted, so you cannot suggest photos.';
      case PhotoSuggestionResult.rateLimited:
        _error = tr
            ? 'Bugün çok fazla öneri gönderdiniz. Lütfen daha sonra tekrar deneyin.'
            : 'You sent too many suggestions today. Please try again later.';
      case PhotoSuggestionResult.notFound:
      case PhotoSuggestionResult.invalid:
        _error = tr ? 'Fotoğraf gönderilemedi.' : 'The photo could not be sent.';
      case PhotoSuggestionResult.failed:
        _error = tr
            ? 'Bir sorun oluştu. Lütfen tekrar deneyin.'
            : 'Something went wrong. Please try again.';
    }
    setState(() => _sending = false);
  }

  @override
  Widget build(BuildContext context) {
    final tr = _isTr(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr ? 'Fotoğraf öner' : 'Suggest a photo',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(widget.contentTitle),
            const SizedBox(height: 14),
            if (_bytes != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.memory(_bytes!, height: 220, width: double.infinity, fit: BoxFit.cover),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sending ? null : () => _pick(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: Text(tr ? 'Galeri' : 'Gallery'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _sending ? null : () => _pick(ImageSource.camera),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: Text(tr ? 'Kamera' : 'Camera'),
                    ),
                  ),
                ],
              ),
            if (_bytes != null) ...[
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: _sending ? null : () => setState(() => _bytes = null),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(tr ? 'Başka fotoğraf seç' : 'Choose another'),
              ),
              TextField(
                controller: _caption,
                maxLength: 200,
                decoration: InputDecoration(
                  labelText: tr ? 'Açıklama (isteğe bağlı)' : 'Caption (optional)',
                ),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(_error!, style: const TextStyle(color: Color(0xFFB71C1C), fontWeight: FontWeight.w700)),
            ],
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _bytes == null || _sending ? null : _send,
              child: _sending
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : Text(tr ? 'Gönder' : 'Send'),
            ),
            const SizedBox(height: 8),
            Text(
              tr
                  ? 'Fotoğrafınız yönetici onayından sonra mekan galerisinde görünür.'
                  : 'Your photo appears in the place gallery after moderator approval.',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
