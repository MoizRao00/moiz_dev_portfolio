import 'dart:math' show min;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../links.dart';
import '../theme.dart';
import '../widgets/ui.dart';

const _gradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFA9400F), AppColors.orange, Color(0xFFEE7A45)],
  stops: [0, .58, 1],
);

/// Orange hero. On load: guide lines draw, "MOIZ" slides out from behind the
/// left guide line, the ghost name drifts in from the right, then the photo
/// comes into focus and the cards follow.
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2300),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _intro.value = 1;
    } else if (_intro.isDismissed) {
      _intro.forward();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    super.dispose();
  }

  /// [child] enters between [begin] and [end] (fractions of the intro).
  Widget _enter(
    double begin,
    double end,
    Widget child, {
    Offset slide = const Offset(0, .08),
    double from = 0,
  }) => AnimatedBuilder(
    animation: _intro,
    child: child,
    builder: (context, child) => focus(
      Interval(begin, end, curve: Curves.easeOutCubic).transform(_intro.value),
      child!,
      slide: slide,
      from: from,
    ),
  );

  Widget _line({double? left, double? top}) => Positioned(
    left: left ?? 0,
    right: left == null ? 0 : null,
    top: top ?? 0,
    bottom: top == null ? 0 : null,
    child: AnimatedBuilder(
      animation: _intro,
      builder: (context, _) {
        final t = const Interval(
          0,
          .45,
          curve: Curves.easeInOutCubic,
        ).transform(_intro.value);
        return Transform(
          transform: left != null
              ? Matrix4.diagonal3Values(1, t, 1)
              : Matrix4.diagonal3Values(t, 1, 1),
          child: Container(
            width: left != null ? 1 : null,
            height: top != null ? 1 : null,
            color: Colors.white.withValues(alpha: .16),
          ),
        );
      },
    ),
  );

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 900;
    final gutter = w * .06;
    final photoW = wide ? min(780.0, w * .6) : w * .96;
    final nameSize = wide ? min(w * .14, 200.0) : w * .26;
    const white = Colors.white;

    return SizedBox(
      height: wide ? 880 : 820,
      child: ClipRect(
        child: Stack(
          children: [
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(gradient: _gradient),
              ),
            ),
            for (final x in [.06, .31, .56, .81]) _line(left: w * x),
            for (final y in [64.0, 360.0, 620.0]) _line(top: y),
            Positioned(
              top: 70,
              left: 0,
              right: 0,
              child: ExcludeSemantics(
                child: _enter(
                  .34,
                  .9,
                  slide: const Offset(.14, 0),
                  Text(
                    'MOIZ',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: heavy(
                      min(w * .23, 330),
                      color: white.withValues(alpha: .11),
                    ).copyWith(height: 1),
                  ),
                ),
              ),
            ),
            Positioned(
              left: (w - photoW) / 2 + (wide ? photoW * .06 : 0),
              bottom: 0,
              width: photoW,
              child: _enter(
                .46,
                1,
                slide: const Offset(0, .03),
                ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (r) => const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black, Colors.transparent],
                    stops: [.64, .96],
                  ).createShader(r),
                  child: Image.asset(
                    'assets/images/moiz_cutout.png',
                    semanticLabel: 'Moiz Rao',
                  ),
                ),
              ),
            ),
            Positioned(
              left: gutter,
              top: wide ? 150 : 96,
              width: 300,
              child: _enter(
                .55,
                1,
                Text(
                  'I BUILD FAST CROSS-PLATFORM APPS FOR MOBILE AND DESKTOP WITH FLUTTER.',
                  style: label(color: white),
                ),
              ),
            ),
            Positioned(
              left: gutter,
              // On phones the name sits above the photo so it never covers the face.
              bottom: wide ? 64 : null,
              top: wide ? null : 190,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _enter(
                    .42,
                    .8,
                    Text(
                      '©2026',
                      style: label(
                        size: 16,
                        color: white,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Clipped at its own left edge only, so the name slides out from behind the guide line.
                  ClipRect(
                    clipper: _LeftEdge(),
                    child: _enter(
                      .18,
                      .68,
                      slide: const Offset(-.42, 0),
                      from: .2,
                      Text(
                        'MOIZ',
                        style: heavy(nameSize, color: white).copyWith(
                          height: .82,
                          letterSpacing: -.055 * nameSize,
                          shadows: const [
                            Shadow(color: Color(0x33000000), blurRadius: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (wide)
              Positioned(
                right: gutter,
                top: 96,
                width: 186,
                child: _enter(
                  .6,
                  1,
                  _ProjectCard(onTap: () => goTo(context, 'Projects')),
                ),
              ),
            Positioned(
              right: wide ? gutter : null,
              left: wide ? null : gutter,
              bottom: wide ? 96 : 24,
              width: min(270, w - 2 * gutter),
              child: _enter(
                .64,
                1,
                _TalkCard(onTap: () => goTo(context, 'Contact')),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 64,
              child: _enter(
                .68,
                1,
                slide: const Offset(0, -.3),
                _Nav(gutter: gutter, wide: wide),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeftEdge extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, -200, size.width + 400, size.height + 200);

  @override
  bool shouldReclip(_LeftEdge oldClipper) => false;
}

class _Nav extends StatelessWidget {
  const _Nav({required this.gutter, required this.wide});
  final double gutter;
  final bool wide;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(horizontal: gutter),
    child: Row(
      children: [
        Text(
          'Moiz Rao',
          style: label(
            size: 16,
            color: Colors.white,
          ).copyWith(letterSpacing: 0, fontWeight: FontWeight.w700),
        ),
        const Spacer(),
        if (wide)
          for (final name in ['Home', 'About', 'Services', 'Contact'])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36),
              child: TextButton(
                onPressed: () => goTo(context, name),
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                child: Text(
                  name,
                  style: body(
                    size: 13,
                    color: Colors.white,
                  ).copyWith(fontWeight: FontWeight.w500),
                ),
              ),
            ),
        const Spacer(),
        IconButton(
          tooltip: 'Open menu',
          color: Colors.white,
          icon: const Icon(Icons.drag_handle, size: 30),
          onPressed: () => openMenu(context),
        ),
      ],
    ),
  );
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => _Lift(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(7),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x403C1400),
            blurRadius: 40,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.asset(
              'assets/images/buildup1.jpeg',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              semanticLabel: 'Build Up app screen',
            ),
          ),
          const Caption('Build Up', 'Fitness'),
        ],
      ),
    ),
  );
}

class _TalkCard extends StatelessWidget {
  const _TalkCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final small = body(size: 11, color: Colors.white.withValues(alpha: .7));
    return _Lift(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(
          color: AppColors.night,
          boxShadow: [
            BoxShadow(
              color: Color(0x4D000000),
              blurRadius: 40,
              offset: Offset(0, 18),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 84,
              height: 84,
              color: AppColors.orange,
              child: Image.asset(
                'assets/images/moiz_cutout.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 84,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Let's Talk", style: small),
                    const Spacer(),
                    Text(
                      'Moiz Rao',
                      style: body(
                        size: 15,
                        color: Colors.white,
                      ).copyWith(fontWeight: FontWeight.w700),
                    ),
                    Text('Flutter Developer', style: small),
                  ],
                ),
              ),
            ),
            Container(
              width: 32,
              height: 32,
              color: Colors.white,
              child: const Icon(
                Icons.north_east,
                size: 14,
                color: AppColors.night,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Clickable card that lifts slightly on hover.
class _Lift extends StatefulWidget {
  const _Lift({required this.child, required this.onTap});
  final Widget child;
  final VoidCallback onTap;

  @override
  State<_Lift> createState() => _LiftState();
}

class _LiftState extends State<_Lift> {
  var _hover = false;

  @override
  Widget build(BuildContext context) => FocusableActionDetector(
    mouseCursor: SystemMouseCursors.click,
    onShowHoverHighlight: (v) => setState(() => _hover = v),
    onShowFocusHighlight: (v) => setState(() => _hover = v),
    actions: {
      ActivateIntent: CallbackAction<ActivateIntent>(
        onInvoke: (_) => widget.onTap(),
      ),
    },
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedSlide(
        offset: Offset(0, _hover ? -.03 : 0),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    ),
  );
}

/// Full-screen dark menu with huge links, opened from the hero's menu button.
void openMenu(BuildContext context) => showGeneralDialog(
  context: context,
  barrierLabel: 'Menu',
  barrierDismissible: true,
  transitionDuration: MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 450),
  transitionBuilder: (context, a, _, child) {
    final t = Curves.easeOutCubic.transform(a.value);
    return Opacity(
      opacity: t,
      child: ImageFiltered(
        enabled: t < 1,
        imageFilter: ImageFilter.blur(
          sigmaX: 12 * (1 - t),
          sigmaY: 12 * (1 - t),
        ),
        child: child,
      ),
    );
  },
  pageBuilder: (menuContext, _, _) {
    final wide = isWide(menuContext);
    void go(String name) {
      Navigator.pop(menuContext);
      goTo(context, name);
    }

    final links = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final name in sections.keys)
          InkWell(
            onTap: () => go(name),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      name.toUpperCase(),
                      style: heavy(
                        (MediaQuery.sizeOf(menuContext).width * .06).clamp(
                          40.0,
                          84.0,
                        ),
                        color: Colors.white,
                      ).copyWith(height: 1.05),
                    ),
                  ),
                  const Icon(Icons.add, color: Colors.white, size: 26),
                ],
              ),
            ),
          ),
      ],
    );
    final aside = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('GitHub', style: body(size: 12, color: Colors.white60)),
        InkWell(
          onTap: () => open(github),
          child: Text('github.com/MoizRao00', style: body(color: Colors.white)),
        ),
        const SizedBox(height: 28),
        Text('Available for', style: body(size: 12, color: Colors.white60)),
        Text(
          'Full-time Flutter roles and freelance projects',
          style: body(color: Colors.white),
        ),
      ],
    );

    return Material(
      color: const Color(0xFF0B0B0B),
      child: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                MediaQuery.sizeOf(menuContext).width * .06,
                96,
                40,
                48,
              ),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: links),
                        SizedBox(width: 320, child: aside),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [links, const SizedBox(height: 48), aside],
                    ),
            ),
            Positioned(
              right: 24,
              top: 12,
              child: IconButton(
                tooltip: 'Close menu',
                color: Colors.white,
                icon: const Icon(Icons.close, size: 28),
                onPressed: () => Navigator.pop(menuContext),
              ),
            ),
          ],
        ),
      ),
    );
  },
);
