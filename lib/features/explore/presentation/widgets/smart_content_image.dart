import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/services/content_image_resolver.dart';

/// Remote image renderer.
///
/// There is intentionally NO bundled-image system here. The first successful
/// remote search is persisted by ContentImageResolver and the same URL is used
/// on every subsequent rebuild/scroll/session for this content key.
class SmartContentImage extends StatefulWidget {
  const SmartContentImage({
    required this.title,
    required this.locale,
    this.city,
    this.country,
    this.category,
    this.preferredUrl,
    this.fit = BoxFit.cover,
    this.showAttribution = false,
    super.key,
  });

  final String title;
  final String locale;
  final String? city;
  final String? country;
  final String? category;
  final String? preferredUrl;
  final BoxFit fit;
  final bool showAttribution;

  @override
  State<SmartContentImage> createState() => _SmartContentImageState();
}

class _SmartContentImageState extends State<SmartContentImage>
    with AutomaticKeepAliveClientMixin {
  ResolvedContentImage? _resolved;
  bool _loading = true;
  bool _failed = false;
  int _attempt = 0;
  int _generation = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _resolveOnce();
  }

  @override
  void didUpdateWidget(covariant SmartContentImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.title != widget.title ||
        oldWidget.city != widget.city ||
        oldWidget.country != widget.country ||
        oldWidget.locale != widget.locale ||
        oldWidget.preferredUrl != widget.preferredUrl) {
      _resolved = null;
      _failed = false;
      _loading = true;
      _attempt = 0;
      _generation++;
      _resolveOnce();
    }
  }

  Future<void> _resolveOnce() async {
    final generation = _generation;
    final result = await ContentImageResolver.instance.resolve(
      title: widget.title,
      locale: widget.locale,
      city: widget.city,
      country: widget.country,
      preferredUrl: widget.preferredUrl,
    );
    if (!mounted || generation != _generation) return;
    final definitiveMiss = result == null &&
        ContentImageResolver.instance.isKnownMiss(
          title: widget.title,
          city: widget.city,
          country: widget.country,
        );
    if (result == null && !definitiveMiss && _attempt < 3) {
      // Transient failures (rate limit, timeout, offline) are retried with a
      // growing delay. A definitive "no image" answer is memoized by the
      // resolver, so these retries cost nothing in that case.
      const delays = [4, 10, 25];
      final wait = Duration(seconds: delays[_attempt]);
      _attempt++;
      Future.delayed(wait, () {
        if (mounted && generation == _generation) _resolveOnce();
      });
      return;
    }
    setState(() {
      _resolved = result;
      _loading = false;
      _failed = result == null;
    });
  }

  IconData _categoryIcon() {
    switch (widget.category) {
      case 'food':
        return Icons.restaurant_rounded;
      case 'drink':
        return Icons.local_cafe_rounded;
      case 'snack':
        return Icons.bakery_dining_rounded;
      case 'fruit':
        return Icons.eco_rounded;
      case 'culture':
        return Icons.theater_comedy_rounded;
      default:
        return Icons.place_rounded;
    }
  }

  Widget _placeholder(BuildContext context) {
    if (_loading) {
      return const ColoredBox(
        color: Color(0xFFF1EEE4),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black54),
          ),
        ),
      );
    }
    // No photo available: a designed card instead of a broken-image icon.
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF4F1E8), Color(0xFFE2DDCC)],
        ),
      ),
      child: Center(
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFF00E5CC),
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: Color(0x33000000), blurRadius: 14, offset: Offset(0, 6)),
            ],
          ),
          child: Icon(_categoryIcon(), size: 32, color: Colors.black),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final image = _resolved;
    if (image == null) return _placeholder(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          // Cards need far fewer pixels than the detail header.
          imageUrl: widget.showAttribution
              ? image.imageUrl
              : image.imageUrl.replaceFirst('/960px-', '/500px-'),
          httpHeaders: const {'User-Agent': 'Edible/1.0 (com.mndrs.edible)'},
          fit: widget.fit,
          memCacheWidth: widget.showAttribution ? 900 : 500,
          filterQuality: FilterQuality.low,
          // Still downloading: a calm blank, not the "no photo" card.
          fadeInDuration: const Duration(milliseconds: 150),
          placeholder: (context, url) => const ColoredBox(color: Color(0xFFF1EEE4)),
          errorWidget: (context, url, error) {
            // Do NOT search again or swap to another image while scrolling.
            // The selected URL is intentionally stable for this content key.
            if (!_failed && mounted) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) setState(() => _failed = true);
              });
            }
            return _placeholder(context);
          },
        ),
        if (widget.showAttribution &&
            image.attribution != null &&
            image.attribution!.trim().isNotEmpty)
          Positioned(
            left: 8,
            right: 8,
            bottom: 8,
            child: GestureDetector(
              onTap: () {
                final uri = Uri.tryParse(image.sourceUrl ?? '');
                if (uri != null && uri.scheme == 'https') {
                  launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
              child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                child: Text(
                  image.attribution!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            ),
          ),
      ],
    );
  }
}
