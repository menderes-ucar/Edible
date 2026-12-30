import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'onboarding_copy.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({required this.languageCode, required this.onDone, super.key});

  final String languageCode;
  final VoidCallback onDone;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _index = 0;

  // Main icon, three satellite icons, stage colour.
  static const _art = [
    (Icons.travel_explore_rounded, Icons.mosque_rounded, Icons.museum_rounded, Icons.park_rounded, AppColors.primarySoft),
    (Icons.restaurant_rounded, Icons.local_cafe_rounded, Icons.bakery_dining_rounded, Icons.icecream_rounded, AppColors.orangeSoft),
    (Icons.map_rounded, Icons.flight_takeoff_rounded, Icons.calendar_month_rounded, Icons.directions_walk_rounded, AppColors.greenSoft),
    (Icons.menu_book_rounded, Icons.public_rounded, Icons.emoji_events_rounded, Icons.location_on_rounded, AppColors.surfaceDeep),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _bubble(IconData icon, double size, Color color, Color iconColor) =>
      Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 24, offset: Offset(0, 10))],
        ),
        child: Icon(icon, size: size * .45, color: iconColor),
      );

  Widget _slide(int i, List<String> t) {
    final (main, a, b, c, stage) = _art[i];
    return LayoutBuilder(
      builder: (context, box) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(children: [
          Container(
            height: box.maxHeight * .62,
            decoration: BoxDecoration(color: stage, borderRadius: BorderRadius.circular(36)),
            child: ExcludeSemantics(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: Stack(alignment: Alignment.center, children: [
                    _bubble(main, 156, AppColors.primaryDark, AppColors.primary),
                    Positioned(left: 16, top: 34, child: _bubble(a, 72, Colors.white, Colors.black)),
                    Positioned(right: 14, top: 62, child: _bubble(b, 62, Colors.white, Colors.black)),
                    Positioned(right: 62, bottom: 20, child: _bubble(c, 68, Colors.white, Colors.black)),
                  ]),
                ),
              ),
            ),
          ),
          const SizedBox(height: 28),
          Text(t[3 + i * 2], textAlign: TextAlign.center, style: const TextStyle(color: Colors.black, fontSize: 28, height: 1.15, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          Text(t[4 + i * 2], textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textLight, fontSize: 16, height: 1.45)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = onboardingCopy[widget.languageCode] ?? onboardingCopy['en']!;
    final last = _index == _art.length - 1;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(children: [
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: widget.onDone,
              style: TextButton.styleFrom(foregroundColor: Colors.black),
              child: Text(t[0]),
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _art.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => _slide(i, t),
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (var i = 0; i < _art.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                width: i == _index ? 26 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _index ? Colors.black : AppColors.border,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(56),
              ),
              onPressed: last
                  ? widget.onDone
                  : () => _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut),
              child: Text(t[last ? 2 : 1], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
      ),
    );
  }
}
