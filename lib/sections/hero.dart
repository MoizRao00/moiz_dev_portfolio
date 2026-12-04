import 'dart:async' show Timer;
import 'dart:math' show min;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

import '../links.dart';
import '../theme.dart';
import '../widgets/ui.dart';

const _photo = 'assets/images/moiz_avatar.png';
// Cut out of its orange studio backdrop, so the ghost name shows behind it.
const _heroPhoto = 'assets/images/moiz_hero.png';

/// Hero intro, one entry per word; words starting with * are the bold phrase.
const _introWords = [
  'I',
  'turn',
  'your',
  'idea',
  'into',
  'a',
  '*fast,',
  '*polished',
  '*Flutter',
  '*app,',
  'from',
  'first',
  'design',
  'to',
  'the',
  'Play Store.', // kept together so "Store." never wraps alone
];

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
            precacheImage(const AssetImage(_heroPhoto), context),
            GoogleFonts.pendingFonts(),
          ])
          // Never wait more than 3s, so a slow font server can't leave the hero blank.
          .timeout(const Duration(seconds: 3), onTimeout: () => [])
          .whenComplete(() => mounted ? _intro.forward() : null);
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
    // Desktop pins a zoomed photo to the top centre and fades it out before the
    // shoulders; phones keep it at the bottom so the name stays readable.
    final photoW = wide ? min(1300.0, w * .8) : w * 1.4;
    final fadeEarly = wide ? .2 : 0.0;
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
              left: (w - photoW) / 2,
              top: wide ? 0 : null,
              bottom: wide ? null : 0,
              width: photoW,
              child: _enter(
                .46,
                1,
                slide: const Offset(0, .03),
                ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (r) => LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: const [Colors.black, Colors.transparent],
                    stops: [.75 - fadeEarly, .98 - fadeEarly],
                  ).createShader(r),
                  child: _Parallax(
                    child: Image.asset(_heroPhoto, semanticLabel: 'Moiz Rao'),
                  ),
                ),
              ),
            ),
            Positioned(
              left: gutter,
              top: wide ? 150 : 96,
              width: wide ? 360 : 320,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Phones skip the label: the name sits right under the intro.
                  if (wide) ...[
                    _enter(
                      .45,
                      .8,
                      Row(
                        children: [
                          Container(width: 28, height: 1.5, color: white),
                          const SizedBox(width: 12),
                          Text(
                            'FLUTTER DEVELOPER',
                            style: label(size: 11, color: white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  Semantics(
                    label: _introWords.join(' ').replaceAll('*', ''),
                    child: ExcludeSemantics(
                      // Word by word, each a beat after the last; the key phrase
                      // (marked *) in bold full white.
                      child: Wrap(
                        spacing: 6,
                        children: [
                          for (final (i, w) in _introWords.indexed)
                            _enter(
                              .5 + i * .025,
                              min(1, .8 + i * .025),
                              Text(
                                w.replaceAll('*', ''),
                                style:
                                    body(
                                      size: wide ? 22 : 17,
                                      color: w.startsWith('*')
                                          ? white
                                          : white.withValues(alpha: .72),
                                    ).copyWith(
                                      height: 1.35,
                                      letterSpacing: -.3,
                                      fontWeight: w.startsWith('*')
                                          ? FontWeight.w700
                                          : FontWeight.w500,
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

/// Header link: no hover fill; on hover (or keyboard focus) the label
/// brightens and a hairline underline draws in from the left.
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
          : const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Stack(
        clipBehavior: Clip.none,
        children: [
          Opacity(opacity: .75 + .25 * t, child: child),
          Positioned(
            left: 0,
            right: 0,
            bottom: -5,
            child: Transform.scale(
              scaleX: t,
              alignment: Alignment.centerLeft,
              child: Container(height: 1, color: Colors.white),
            ),
          ),
        ],
      ),
      child: Text(
        widget.name.toUpperCase(),
        style: label(size: 13, color: Colors.white),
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
        const _Clock(),
        const Spacer(),
        if (wide) ...[
          for (final name in sections.keys)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: _NavLink(name),
            ),
          const SizedBox(width: 24),
        ],
        _MenuButton(onTap: () => openMenu(context)),
      ],
    ),
  );
}

/// Moiz's local time in Lahore (UTC+5, no daylight saving), for clients in
/// other time zones. Rebuilds only when the minute changes.
class _Clock extends StatefulWidget {
  const _Clock();

  @override
  State<_Clock> createState() => _ClockState();
}

/// [now] as HH:MM in Lahore (UTC+5, no daylight saving).
String lahoreTime(DateTime now) {
  final t = now.toUtc().add(const Duration(hours: 5));
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(t.hour)}:${two(t.minute)}';
}

class _ClockState extends State<_Clock> {
  Timer? _timer;
  String _time = lahoreTime(DateTime.now());

  @override
  void initState() {
    super.initState();
    _tick();
  }

  /// Wakes once, just after the next minute starts.
  void _tick() =>
      _timer = Timer(Duration(seconds: 60 - DateTime.now().second), () {
        setState(() => _time = lahoreTime(DateTime.now()));
        _tick();
      });

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Local time in Lahore, $_time',
    child: ExcludeSemantics(
      child: Text.rich(
        TextSpan(
          text: 'LAHORE  ',
          children: [
            TextSpan(
              text: _time,
              style: const TextStyle(
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            TextSpan(
              text: '  PKT',
              style: TextStyle(color: Colors.white.withValues(alpha: .6)),
            ),
          ],
        ),
        style: label(size: 13, color: Colors.white),
      ),
    ),
  );
}

/// Round hairline button with two bars. On hover it fills white and the
/// short bar evens out; with [close] the bars turn into an X once shown.
class _MenuButton extends StatefulWidget {
  const _MenuButton({required this.onTap, this.close = false});
  final VoidCallback onTap;
  final bool close;

  @override
  State<_MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<_MenuButton> {
  bool _on = false, _x = false;

  @override
  void initState() {
    super.initState();
    if (widget.close) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => mounted ? setState(() => _x = true) : null,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 500);
    const curve = Curves.easeOutCubic;
    final ink = _on ? AppColors.night : Colors.white;
    Widget bar(double top, double width, double turns) => AnimatedPositioned(
      duration: d,
      curve: curve,
      top: top,
      right: 14,
      child: AnimatedRotation(
        turns: turns,
        duration: d,
        curve: curve,
        child: AnimatedContainer(
          duration: d,
          curve: curve,
          width: width,
          height: 1.5,
          color: ink,
        ),
      ),
    );
    return Semantics(
      button: true,
      label: widget.close ? 'Close menu' : 'Open menu',
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _on = v),
        onFocusChange: (v) => setState(() => _on = v),
        customBorder: const CircleBorder(),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        child: AnimatedContainer(
          duration: d,
          curve: curve,
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _on ? Colors.white : Colors.white.withValues(alpha: 0),
            border: Border.all(color: Colors.white.withValues(alpha: .4)),
          ),
          child: Stack(
            children: [
              bar(_x ? 23 : 19.5, 20, _x ? .125 : 0),
              bar(_x ? 23 : 27, _x || _on ? 20 : 12, _x ? -.125 : 0),
            ],
          ),
        ),
      ),
    );
  }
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
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Color(0xFF3DDC84),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "LET'S TALK",
                          style: label(size: 10, color: Colors.white),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // One line each: the card is a fixed 84px tall.
                    Text(
                      'Flutter Developer',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body(
                        size: 15,
                        color: Colors.white,
                      ).copyWith(fontWeight: FontWeight.w700, height: 1.2),
                    ),
                    Text(
                      'Software Engineer',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: small,
                    ),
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
                Text(
                  'AI SPEED,\nHUMAN CRAFT',
                  style: heavy(28, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  'I write and review every line myself, and use AI to plan, test and ship it faster.',
                  style: body(
                    size: 13,
                    color: Colors.white.withValues(alpha: .78),
                  ),
                ),
              ],
            ),
          ),
          const Caption('AI + hand-coded', 'Engineering'),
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
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    ),
  );
}

/// Dark panel that glides in from the right over a softly blurred page:
/// numbered links rise in one after another, contact links at the foot.
void openMenu(BuildContext context) => showGeneralDialog(
  context: context,
  barrierLabel: 'Menu',
  barrierDismissible: true,
  barrierColor: Colors.black.withValues(alpha: .4),
  transitionDuration: MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 900),
  transitionBuilder: (context, a, _, child) {
    final t = Curves.easeOutQuart.transform(a.value);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8 * t, sigmaY: 8 * t),
      child: Align(
        alignment: Alignment.centerRight,
        child: FractionalTranslation(
          translation: Offset(1 - t, 0),
          child: child,
        ),
      ),
    );
  },
  pageBuilder: (menuContext, a, _) {
    final width = MediaQuery.sizeOf(menuContext).width;
    void go(String name) {
      Navigator.pop(menuContext);
      goTo(context, name);
    }

    return SizedBox(
      width: width < 600 ? width : 520,
      height: double.infinity,
      child: Material(
        color: const Color(0xFF0B0B0B),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, c) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: c.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(48, 28, 32, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'MENU',
                              style: label(size: 12, color: Colors.white54),
                            ),
                            const Spacer(),
                            _MenuButton(
                              close: true,
                              onTap: () => Navigator.pop(menuContext),
                            ),
                          ],
                        ),
                        const Spacer(),
                        for (final (i, name) in sections.keys.indexed)
                          _MenuLink(i, name, a, () => go(name)),
                        const Spacer(),
                        Container(height: 1, color: Colors.white12),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: const BoxDecoration(
                                color: Color(0xFF3DDC84),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Available for new projects',
                              style: body(size: 13, color: Colors.white70),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Wrap(
                          spacing: 28,
                          runSpacing: 12,
                          children: [
                            for (final (text, url) in [
                              ('Email', 'mailto:$email'),
                              ('WhatsApp', whatsapp),
                              ('GitHub', github),
                              if (isLive(linkedin)) ('LinkedIn', linkedin),
                            ])
                              InkWell(
                                onTap: () => open(url),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  child: Text(
                                    text.toUpperCase(),
                                    style: label(size: 12, color: Colors.white),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  },
);

/// One numbered menu link. It rises in with the panel, a beat after the one
/// above it, and glides right and turns orange on hover.
class _MenuLink extends StatefulWidget {
  const _MenuLink(this.index, this.name, this.entrance, this.onTap);
  final int index;
  final String name;
  final Animation<double> entrance;
  final VoidCallback onTap;

  @override
  State<_MenuLink> createState() => _MenuLinkState();
}

class _MenuLinkState extends State<_MenuLink> {
  bool _on = false;

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.sizeOf(context).width * .05).clamp(40.0, 60.0);
    return AnimatedBuilder(
      animation: widget.entrance,
      builder: (context, child) {
        final e = Curves.easeOutQuart.transform(
          ((widget.entrance.value - .2 - widget.index * .08) / .5).clamp(
            0.0,
            1.0,
          ),
        );
        return Opacity(
          opacity: e,
          child: Transform.translate(
            offset: Offset(0, 28 * (1 - e)),
            child: child,
          ),
        );
      },
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _on = v),
        onFocusChange: (v) => setState(() => _on = v),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: _on ? 1 : 0),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          builder: (context, t, _) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                SizedBox(
                  width: 44,
                  child: Text(
                    '0${widget.index + 1}',
                    style: label(
                      size: 12,
                      color: Color.lerp(Colors.white38, AppColors.orange, t)!,
                    ),
                  ),
                ),
                Transform.translate(
                  offset: Offset(14 * t, 0),
                  child: Text(
                    widget.name.toUpperCase(),
                    style: heavy(
                      size,
                      color: Color.lerp(Colors.white, AppColors.orange, t)!,
                    ).copyWith(height: 1.1),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
