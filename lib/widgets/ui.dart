import 'dart:math' show exp;
import 'dart:ui' show ImageFilter;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../theme.dart';

/// One key per page section, for the nav links and the menu.
final sections = {
  for (final name in ['Home', 'About', 'Services', 'Contact'])
    name: GlobalKey(debugLabel: name),
};

void goTo(BuildContext context, String name) => Scrollable.ensureVisible(
  sections[name]!.currentContext!,
  duration: MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : const Duration(milliseconds: 800),
  curve: Curves.easeOutCubic,
);

bool isWide(BuildContext context) => MediaQuery.sizeOf(context).width >= 900;

/// Centres content at 1200px with the page gutters.
class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.child,
    this.top = 0,
    this.bottom = 0,
  });
  final Widget child;
  final double top, bottom;

  @override
  Widget build(BuildContext context) {
    final side = MediaQuery.sizeOf(context).width < 600 ? 20.0 : 40.0;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: EdgeInsets.fromLTRB(side, top, side, bottom),
          child: child,
        ),
      ),
    );
  }
}

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key, this.dark = false});
  final String text;
  final bool dark;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: dark ? Colors.white.withValues(alpha: .12) : AppColors.chip,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Dot(),
        const SizedBox(width: 8),
        Text(
          text.toUpperCase(),
          style: label(size: 11, color: dark ? Colors.white : AppColors.ink),
        ),
      ],
    ),
  );
}

class Dot extends StatelessWidget {
  const Dot({super.key});

  @override
  Widget build(BuildContext context) => Container(
    width: 6,
    height: 6,
    decoration: const BoxDecoration(
      color: AppColors.orange,
      shape: BoxShape.circle,
    ),
  );
}

/// Two-line uppercase heading: first line ink, second line muted.
class TwoTone extends StatelessWidget {
  const TwoTone(
    this.first,
    this.second, {
    super.key,
    this.center = false,
    this.light = false,
  });
  final String first, second;
  final bool center, light;

  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.sizeOf(context).width * .056).clamp(40.0, 80.0);
    final base = heavy(size, color: light ? Colors.white : AppColors.ink);
    var i = 0;
    Widget line(String text, TextStyle style) => Wrap(
      alignment: center ? WrapAlignment.center : WrapAlignment.start,
      spacing: size * .24,
      children: [
        for (final word in text.toUpperCase().split(' '))
          Reveal(
            delay: Duration(milliseconds: 90 * i++),
            child: Text(word, style: style),
          ),
      ],
    );
    return Semantics(
      header: true,
      label: '$first $second',
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: center
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            line(first, base),
            line(
              second,
              base.copyWith(color: light ? Colors.white : AppColors.mute),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tag above a two-tone heading, the opening of most sections.
class Heading extends StatelessWidget {
  const Heading(
    this.tag,
    this.first,
    this.second, {
    super.key,
    this.center = false,
  });
  final String tag, first, second;
  final bool center;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start,
    children: [
      Reveal(child: Tag(tag)),
      const SizedBox(height: 20),
      TwoTone(first, second, center: center),
    ],
  );
}

/// Orange stand-in for an image that will be added later.
class ImageSlot extends StatelessWidget {
  const ImageSlot({super.key, this.text = 'Image', this.ratio = 4 / 3});
  final String text;
  final double ratio;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: ratio,
    child: DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-.6, -.8),
          radius: 1.4,
          colors: [Color(0xFFF2A27E), AppColors.orange, Color(0xFF9E3C15)],
          stops: [0, .55, 1],
        ),
      ),
      child: Center(
        child: Text(
          text.toUpperCase(),
          textAlign: TextAlign.center,
          style: label(size: 12, color: Colors.white),
        ),
      ),
    ),
  );
}

/// The grey strip under a project picture: "● NAME   /kind".
class Caption extends StatelessWidget {
  const Caption(this.name, this.kind, {super.key});
  final String name, kind;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(top: 7),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
    color: const Color(0xFFEDEDE9),
    child: Row(
      children: [
        const Dot(),
        const SizedBox(width: 6),
        Expanded(child: Text(name.toUpperCase(), style: label(size: 11))),
        Text('/$kind', style: body(size: 11, color: const Color(0xFF6E6E6A))),
      ],
    ),
  );
}

/// Orange-edged button used for "All projects".
class EdgeButton extends StatelessWidget {
  const EdgeButton(this.text, {super.key, required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.chip,
    child: InkWell(
      onTap: onTap,
      child: Container(
        height: 44,
        padding: const EdgeInsets.only(left: 16, right: 6),
        decoration: const BoxDecoration(
          border: Border(left: BorderSide(color: AppColors.orange, width: 3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text.toUpperCase(), style: label(size: 12)),
            const SizedBox(width: 14),
            Container(
              width: 32,
              height: 32,
              color: AppColors.orange,
              child: const Icon(
                Icons.north_east,
                size: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Brings [child] into focus (blur, fade, rise) the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = Duration.zero});
  final Widget child;

  /// Wait after scrolling into view, for staggered entrances.
  final Duration delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  // The delay is the front of one longer animation, so no timer is needed.
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200) + widget.delay,
  );
  late final _curve = Interval(
    widget.delay.inMilliseconds / _c.duration!.inMilliseconds,
    1,
    curve: Curves.easeOutQuart, // long, soft landing
  );
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
      return;
    }
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position?..addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (!mounted || !_c.isDismissed) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy <
        MediaQuery.sizeOf(context).height * .92) {
      _position?.removeListener(_check);
      _c.forward();
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    child: widget.child,
    builder: (context, child) => focus(_curve.transform(_c.value), child!),
  );
}

/// Shared look of every entrance: at t=0 blurred, faded and [slide] away (as a
/// fraction of the child's size); at t=1 exactly the child.
Widget focus(
  double t,
  Widget child, {
  Offset slide = const Offset(0, .08),
  double from = 0,
}) {
  // The blur clears by 70% of the way, so the filter switches off while the
  // child is still moving instead of snapping sharp on the last frame.
  final blur = 14 * (1 - t / .7).clamp(0.0, 1.0);
  return Opacity(
    opacity: from + (1 - from) * t,
    child: FractionalTranslation(
      translation: slide * (1 - t),
      child: ImageFiltered(
        enabled: blur > 0,
        imageFilter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: child,
      ),
    ),
  );
}

/// Mouse-wheel notches glide instead of jumping: the page keeps easing toward
/// where the wheel has sent it, so fast notches blend into one motion. Sits
/// inside the scroll view so it claims each wheel event before the scroll
/// view's own (instant) handling.
class SmoothWheel extends StatefulWidget {
  const SmoothWheel({super.key, required this.child});
  final Widget child;

  @override
  State<SmoothWheel> createState() => _SmoothWheelState();
}

class _SmoothWheelState extends State<SmoothWheel>
    with SingleTickerProviderStateMixin {
  late final _ticker = createTicker(_step);
  late ScrollPosition _position;
  double _target = 0, _last = 0;
  Duration _then = Duration.zero;

  void _scroll(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    _position = Scrollable.of(context).position;
    if (!_ticker.isActive) {
      _target = _last = _position.pixels;
      _then = Duration.zero;
      _ticker.start();
    }
    _target = (_target + event.scrollDelta.dy).clamp(
      _position.minScrollExtent,
      _position.maxScrollExtent,
    );
  }

  void _step(Duration now) {
    // Something else moved the page (scrollbar, keys, a nav link): let it.
    if ((_position.pixels - _last).abs() > 1) return _ticker.stop();
    final dt = (now - _then).inMicroseconds / 1e6;
    _then = now;
    final gap = _target - _last;
    _last = gap.abs() < .5 ? _target : _last + gap * (1 - exp(-7 * dt));
    _position.jumpTo(_last);
    if (_last == _target) _ticker.stop();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? widget.child
      : Listener(
          behavior: HitTestBehavior.translucent, // blank areas scroll too
          onPointerSignal: (event) => GestureBinding
              .instance
              .pointerSignalResolver
              .register(event, _scroll),
          child: widget.child,
        );
}
