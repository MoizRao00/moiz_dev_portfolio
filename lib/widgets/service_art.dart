import 'package:flutter/material.dart';

import '../theme.dart';

/// The picture beside each "What I do" service: a small scene on the hero's
/// orange, drawn on a 400x300 canvas and scaled to fit. Lifts slightly on hover.
class ServiceArt extends StatelessWidget {
  const ServiceArt(this.index, {super.key, this.hover = false});
  final int index;
  final bool hover;

  static const _scenes = [_mobile, _backend, _architecture, _design, _ai];

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: AspectRatio(
      aspectRatio: 4 / 3,
      child: ClipRect(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-.6, -.8),
              radius: 1.4,
              colors: [Color(0xFFF2A27E), AppColors.orange, Color(0xFF9E3C15)],
              stops: [0, .55, 1],
            ),
          ),
          child: FittedBox(
            child: SizedBox(
              width: 400,
              height: 300,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  for (final x in [100.0, 300.0]) _guide(left: x),
                  _guide(top: 150),
                  Positioned.fill(
                    child: AnimatedScale(
                      scale: hover ? 1.04 : 1,
                      duration: const Duration(milliseconds: 700),
                      curve: Curves.easeOutCubic,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: _scenes[index](),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _guide({double? left, double? top}) => Positioned(
  left: left ?? 0,
  right: left == null ? 0 : null,
  top: top ?? 0,
  bottom: top == null ? 0 : null,
  child: Container(
    width: left != null ? 1 : null,
    height: top != null ? 1 : null,
    color: Colors.white.withValues(alpha: .14),
  ),
);

const _shadow = [
  BoxShadow(color: Color(0x40000000), blurRadius: 30, offset: Offset(0, 14)),
];

/// White or night card with the site's soft drop shadow.
Widget _card(Widget child, {bool dark = false, EdgeInsets? pad}) => Container(
  padding: pad ?? const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: dark ? AppColors.night : Colors.white,
    borderRadius: BorderRadius.circular(10),
    boxShadow: _shadow,
  ),
  child: child,
);

Widget _small(String text, {Color color = AppColors.ink, double size = 11}) =>
    Text(
      text,
      style: label(size: size, color: color).copyWith(height: 1.2),
    );

Widget appPhone(String shot, double turns) => RotationTransition(
  turns: AlwaysStoppedAnimation(turns),
  child: Container(
    width: 128,
    height: 278,
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: AppColors.night,
      borderRadius: BorderRadius.circular(24),
      boxShadow: _shadow,
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(19),
      child: Image.asset(shot, fit: BoxFit.cover),
    ),
  ),
);

// 001: two of Moiz's own apps, tilted, running past the bottom edge.
List<Widget> _mobile() => [
  Positioned(
    left: 96,
    top: 46,
    child: appPhone('assets/images/pandoo1.jpeg', -.025),
  ),
  Positioned(
    left: 178,
    top: 30,
    child: appPhone('assets/images/buildup1.jpeg', .02),
  ),
];

// 002: the app in the middle, wired to the three backends.
List<Widget> _backend() {
  Widget node(String name, IconData icon) => _card(
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.orange),
        const SizedBox(width: 8),
        _small(name.toUpperCase()),
      ],
    ),
    pad: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  );
  return [
    const Positioned.fill(child: CustomPaint(painter: _Wires())),
    Positioned(
      left: 28,
      top: 40,
      child: node('Firebase', Icons.local_fire_department),
    ),
    Positioned(right: 28, top: 40, child: node('Supabase', Icons.bolt)),
    Positioned(
      left: 136,
      bottom: 30,
      child: node('Node.js', Icons.dns_outlined),
    ),
    Positioned(
      left: 130,
      top: 116,
      width: 140,
      child: _card(
        dark: true,
        Row(
          children: [
            const Icon(Icons.phone_iphone, size: 20, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _small('YOUR APP', color: Colors.white),
                  const SizedBox(height: 3),
                  Text(
                    'Realtime sync',
                    style: body(size: 10, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  ];
}

/// Lines from the app card (centre) to each backend card.
class _Wires extends CustomPainter {
  const _Wires();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: .7)
      ..strokeWidth = 1.5;
    const hub = Offset(200, 140);
    for (final end in const [
      Offset(90, 62),
      Offset(310, 62),
      Offset(200, 250),
    ]) {
      canvas.drawLine(hub, end, paint);
      canvas.drawCircle(end, 3, paint);
    }
  }

  @override
  bool shouldRepaint(_Wires oldDelegate) => false;
}

// 003: the three clean-architecture layers, stacked with depth.
List<Widget> _architecture() {
  const layers = [
    ('Presentation', 'Widgets and state'),
    ('Domain', 'Use cases and rules'),
    ('Data', 'Repositories and APIs'),
  ];
  return [
    for (final (i, (name, role)) in layers.indexed.toList().reversed)
      Positioned(
        left: 70 + i * 26.0,
        top: 46 + i * 74.0,
        width: 230,
        child: _card(
          dark: i == 0,
          pad: const EdgeInsets.all(16),
          Row(
            children: [
              Text('0${i + 1}', style: heavy(22, color: AppColors.orange)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _small(
                      name.toUpperCase(),
                      color: i == 0 ? Colors.white : AppColors.ink,
                      size: 12,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      role,
                      style: body(
                        size: 11,
                        color: i == 0 ? Colors.white70 : AppColors.body,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
  ];
}

// 004: a design frame with a selected button, beside the Flutter code for it.
List<Widget> _design() {
  Widget block(double w, double h, {Color color = const Color(0xFFE8E8E4)}) =>
      Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      );
  Widget handle() => Container(
    width: 7,
    height: 7,
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: AppColors.orange, width: 1.5),
    ),
  );
  const code = [
    ('FilledButton', '('),
    ('  onPressed', ': start,'),
    ('  child', ': Text('),
    ("    'Get started'", ','),
    ('  ),', ''),
    (')', ''),
  ];
  return [
    Positioned(
      left: 34,
      top: 52,
      width: 160,
      child: _card(
        pad: const EdgeInsets.all(14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            block(90, 10, color: AppColors.ink),
            const SizedBox(height: 8),
            block(130, 7),
            const SizedBox(height: 5),
            block(110, 7),
            const SizedBox(height: 16),
            block(132, 70),
            const SizedBox(height: 16),
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 132,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.night,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: _small('GET STARTED', color: Colors.white, size: 9),
                ),
                Positioned.fill(
                  left: -4,
                  top: -4,
                  right: -4,
                  bottom: -4,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.orange, width: 1.5),
                    ),
                  ),
                ),
                Positioned(left: -7, top: -7, child: handle()),
                Positioned(right: -7, bottom: -7, child: handle()),
              ],
            ),
          ],
        ),
      ),
    ),
    Positioned(
      left: 182,
      top: 92,
      width: 186,
      child: _card(
        dark: true,
        pad: const EdgeInsets.all(14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                for (final c in const [
                  Color(0xFFFF5F57),
                  Color(0xFFFEBC2E),
                  Color(0xFF28C840),
                ])
                  Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.only(right: 5),
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            for (final (a, b) in code)
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: a,
                      style: TextStyle(
                        color: a.contains("'")
                            ? const Color(0xFFF2A27E)
                            : Colors.white,
                      ),
                    ),
                    TextSpan(
                      text: b,
                      style: const TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
                style: body(size: 11).copyWith(height: 1.7),
              ),
          ],
        ),
      ),
    ),
  ];
}

// 005: one AI-assisted session, from the request to a build ready to ship.
List<Widget> _ai() {
  Widget step(String text) => Padding(
    padding: const EdgeInsets.only(top: 9),
    child: Row(
      children: [
        const Icon(Icons.check_circle, size: 15, color: AppColors.orange),
        const SizedBox(width: 8),
        Flexible(
          child: Text(text, style: body(size: 12, color: Colors.white)),
        ),
      ],
    ),
  );
  return [
    Positioned(
      left: 50,
      top: 40,
      width: 280,
      child: _card(
        dark: true,
        pad: const EdgeInsets.all(18),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.auto_awesome,
                  size: 16,
                  color: AppColors.orange,
                ),
                const SizedBox(width: 8),
                _small('AI SESSION', color: Colors.white),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Add Google sign-in, with tests',
                style: body(size: 12, color: Colors.white),
              ),
            ),
            const SizedBox(height: 4),
            step('Plan reviewed'),
            step('Code written and refactored'),
            step('Tests passing'),
          ],
        ),
      ),
    ),
    Positioned(
      right: 34,
      bottom: 30,
      child: _card(
        pad: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _small('READY TO SHIP'),
            const SizedBox(width: 8),
            const Icon(Icons.north_east, size: 14, color: AppColors.orange),
          ],
        ),
      ),
    ),
  ];
}
