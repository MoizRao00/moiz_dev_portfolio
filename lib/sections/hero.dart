import 'dart:math' show min;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../links.dart';
import '../theme.dart';
import '../widgets/ui.dart';

const _photo = 'assets/images/moiz_me.png';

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
      // Wait for the photo and fonts, or a slow first load plays the intro to an empty page.
      Future.wait([
        precacheImage(const AssetImage(_photo), context),
        GoogleFonts.pendingFonts(),
      ]).whenComplete(() => mounted ? _intro.forward() : null);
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
      Interval(begin, end, curve: Curves.easeOutQuart).transform(_intro.value),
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
    final photoW = wide ? min(900.0, w * .62) : w * .96;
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
                  child: _Parallax(
                    child: Image.asset(_photo, semanticLabel: 'Moiz Rao'),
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
                  'I BUILD FAST CROSS-PLATFORM APPS WITH FLUTTER, AND USE ADVANCED AI TOOLS TO SHIP THEM SOONER.',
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
                  // Letter by letter: each one rises out of a blur, a beat after the last.
                  Semantics(
                    label: 'Moiz',
                    child: ExcludeSemantics(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final (i, letter) in 'MOIZ'.split('').indexed)
                            _enter(
                              .18 + i * .07,
                              .56 + i * .07,
                              slide: const Offset(0, .5),
                              Text(
                                letter,
                                style: heavy(nameSize, color: white).copyWith(
                                  height: .82,
                                  letterSpacing: -.055 * nameSize,
                                  shadows: const [
                                    Shadow(
                                      color: Color(0x33000000),
                                      blurRadius: 24,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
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
                width: 250,
                child: _enter(
                  .6,
                  1,
                  _AiCard(onTap: () => goTo(context, 'Services')),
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

/// Moves [child] down at a quarter of the scroll speed, so the photo lags behind the page.
class _Parallax extends StatelessWidget {
  const _Parallax({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final position = Scrollable.of(context).position;
    return ListenableBuilder(
      listenable: position,
      child: child,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, position.pixels * .25),
        child: child,
      ),
    );
  }
}

/// Header link: no hover fill; on hover (or keyboard focus) the text springs
/// up and an underline grows out from the centre.
class _NavLink extends StatefulWidget {
  const _NavLink(this.name);
  final String name;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _on = false;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => goTo(context, widget.name),
    onHover: (v) => setState(() => _on = v),
    onFocusChange: (v) => setState(() => _on = v),
    style: TextButton.styleFrom(
      foregroundColor: Colors.white,
      overlayColor: Colors.transparent,
    ),
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: _on ? 1 : 0),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 450),
      curve: Curves.easeOutBack,
      builder: (context, t, child) => Stack(
        clipBehavior: Clip.none,
        children: [
          Transform.translate(offset: Offset(0, -4 * t), child: child),
          Positioned(
            left: 0,
            right: 0,
            bottom: -6,
            child: Transform.scale(
              scaleX: t.clamp(0, 1),
              child: Container(height: 2, color: Colors.white),
            ),
          ),
        ],
      ),
      child: Text(
        widget.name,
        style: body(
          size: 13,
          color: Colors.white,
        ).copyWith(fontWeight: FontWeight.w500),
      ),
    ),
  );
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
              child: _NavLink(name),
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
                _photo,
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
                    Text('Software Engineer', style: small),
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

/// Top-right hero card: how Moiz works.
class _AiCard extends StatelessWidget {
  const _AiCard({required this.onTap});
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 18),
            color: AppColors.night,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.auto_awesome,
                  color: AppColors.orange,
                  size: 22,
                ),
                const SizedBox(height: 14),
                Text('WORKING\nWITH AI', style: heavy(28, color: Colors.white)),
                const SizedBox(height: 12),
                Text(
                  'A software engineer who uses advanced AI tools to plan, build and test faster.',
                  style: body(
                    size: 13,
                    color: Colors.white.withValues(alpha: .78),
                  ),
                ),
              ],
            ),
          ),
          const Caption('AI-assisted', 'Engineering'),
        ],
      ),
    ),
  );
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
          'Software engineering and Flutter roles, and freelance projects',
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
