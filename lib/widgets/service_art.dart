import 'package:flutter/material.dart';

import '../theme.dart';

/// The picture beside each "What I do" service: a small scene on the hero's
/// orange, drawn on a 400x300 canvas and scaled to fit. Its pieces rise into
/// place one after another each time it appears.
class ServiceArt extends StatelessWidget {
  const ServiceArt(this.index, {super.key});
  final int index;

  static const _scenes = [_mobile, _backend, _architecture, _design, _ai];

  @override
  Widget build(BuildContext context) {
    final scene = _scenes[index]().cast<Positioned>();
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: 4 / 3,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.white.withValues(alpha: .18)),
            ),
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-.6, -.8),
                  radius: 1.5,
                  colors: [
                    Color(0xFFF4AE8C),
                    AppColors.orange,
                    Color(0xFF8A3210),
                  ],
                  stops: [0, .5, 1],
                ),
              ),
              child: FittedBox(
                child: SizedBox(
                  width: 400,
                  height: 300,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: MediaQuery.disableAnimationsOf(context)
                        ? Duration.zero
                        : const Duration(milliseconds: 1200),
                    builder: (context, t, _) => Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Positioned.fill(
                          child: CustomPaint(painter: _Dots()),
                        ),
                        for (final (i, p) in scene.indexed)
                          Positioned(
                            left: p.left,
                            top: p.top,
                            right: p.right,
                            bottom: p.bottom,
                            width: p.width,
                            height: p.height,
                            child: _rise(
                              Curves.easeOutQuart.transform(
                                ((t - i * .1) / .6).clamp(0.0, 1.0),
                              ),
                              p.child,
                            ),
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
  }
}

/// One piece of a scene, [e] of the way from 14px low and clear to in place.
Widget _rise(double e, Widget child) => Opacity(
  opacity: e,
  child: Transform.translate(offset: Offset(0, 14 * (1 - e)), child: child),
);

/// A faint dot grid, like a design tool's canvas.
class _Dots extends CustomPainter {
  const _Dots();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: .22);
    for (var x = 10.0; x < size.width; x += 20) {
      for (var y = 10.0; y < size.height; y += 20) {
        canvas.drawCircle(Offset(x, y), .9, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_Dots oldDelegate) => false;
}

const _shadow = [
  BoxShadow(color: Color(0x24000000), blurRadius: 40, offset: Offset(0, 20)),
  BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 3)),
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

/// One app screen as a frameless floating card: rounded corners, a thin
/// light edge and a soft shadow, no phone bezel.
Widget appPhone(String shot, double turns) => RotationTransition(
  turns: AlwaysStoppedAnimation(turns),
  child: Container(
    width: 128,
    foregroundDecoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withValues(alpha: .7)),
    ),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: const [
        BoxShadow(
          color: Color(0x2E000000),
          blurRadius: 48,
          offset: Offset(0, 24),
        ),
        BoxShadow(
          color: Color(0x14000000),
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(16),
      // Full width, natural height: the whole screenshot shows, nothing cropped.
      child: Image.asset(shot, fit: BoxFit.fitWidth),
    ),
  ),
);

/// Small rounded tag, white or night.
Widget _pill(String text, {bool dark = false}) => _card(
  dark: dark,
  pad: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  _small(text, color: dark ? Colors.white : AppColors.ink, size: 10),
);

// 001: three of Moiz's own apps fanned out, running past the bottom edge.
List<Widget> _mobile() => [
  Positioned(
    left: 44,
    top: 66,
    child: appPhone('assets/images/buildup3.jpeg', -.04),
  ),
  Positioned(
    left: 228,
    top: 66,
    child: appPhone('assets/images/app_lingua_home.jpg', .04),
  ),
  Positioned(
    left: 136,
    top: 34,
    child: appPhone('assets/images/pandoo1.jpeg', 0),
  ),
  Positioned(left: 20, top: 18, child: _pill('ANDROID  ·  iOS  ·  WEB')),
];

// 002: the app in the middle, wired to the three backends.
List<Widget> _backend() {
  Widget node(String name, String role, IconData icon) => _card(
    pad: const EdgeInsets.fromLTRB(8, 8, 14, 8),
    Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: AppColors.orange.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 16, color: AppColors.orange),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _small(name.toUpperCase(), size: 10),
            Text(role, style: body(size: 10).copyWith(height: 1.3)),
          ],
        ),
      ],
    ),
  );
  return [
    const Positioned.fill(child: CustomPaint(painter: _Wires())),
    Positioned(
      left: 20,
      top: 32,
      child: node('Firebase', 'Auth, Firestore', Icons.local_fire_department),
    ),
    Positioned(
      right: 20,
      top: 32,
      child: node('Supabase', 'Postgres', Icons.bolt),
    ),
    Positioned(
      left: 150,
      bottom: 26,
      child: node('Node.js', 'REST API', Icons.dns_outlined),
    ),
    Positioned(
      left: 130,
      top: 120,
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
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF3DDC84),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          'Live sync',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: body(size: 10, color: Colors.white70),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    Positioned(
      left: 20,
      bottom: 34,
      child: _pill('200 OK · 84 MS', dark: true),
    ),
  ];
}

/// Curved wires from the app card (centre) to each backend card, each with
/// a data packet halfway along.
class _Wires extends CustomPainter {
  const _Wires();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = Colors.white.withValues(alpha: .75)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final white = Paint()..color = Colors.white;
    final night = Paint()..color = AppColors.night;
    for (final (from, bend, to) in const [
      (Offset(130, 147), Offset(90, 147), Offset(90, 78)),
      (Offset(270, 147), Offset(310, 147), Offset(310, 78)),
      (Offset(200, 174), Offset(220, 180), Offset(220, 230)),
    ]) {
      final path = Path()
        ..moveTo(from.dx, from.dy)
        ..quadraticBezierTo(bend.dx, bend.dy, to.dx, to.dy);
      canvas.drawPath(path, line);
      canvas.drawCircle(to, 3, white);
      final metric = path.computeMetrics().first;
      final mid = metric.getTangentForOffset(metric.length / 2)!.position;
      canvas
        ..drawCircle(mid, 5, night)
        ..drawCircle(mid, 2.5, white);
    }
  }

  @override
  bool shouldRepaint(_Wires oldDelegate) => false;
}

// 003: the three clean-architecture layers as an exploded isometric stack.
List<Widget> _architecture() {
  const layers = [
    ('Data', 'Repositories and APIs', Color(0xFFF4F4F2), Color(0xFFC9C9C2)),
    ('Domain', 'Use cases and rules', Colors.white, Color(0xFFD6D6D0)),
    ('Presentation', 'Widgets and state', AppColors.night, Colors.black),
  ];
  final iso = Matrix4.diagonal3Values(1, .58, 1)..rotateZ(-.785);
  Widget slab(Color color, {Widget? child, List<BoxShadow>? shadow}) =>
      Transform(
        alignment: Alignment.center,
        transform: iso,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: shadow,
          ),
          child: child,
        ),
      );
  return [
    for (final (i, (name, role, face, edge)) in layers.indexed) ...[
      Positioned(
        left: 50,
        top: 155 - i * 65.0,
        width: 120,
        height: 120,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Transform.translate(
              offset: const Offset(0, 9),
              child: slab(edge, shadow: _shadow),
            ),
            slab(
              face,
              // Counter-rotated so the number lies flat along the slab.
              child: Transform.rotate(
                angle: .785,
                child: Text(
                  '0${3 - i}',
                  style: heavy(30, color: AppColors.orange),
                ),
              ),
            ),
          ],
        ),
      ),
      Positioned(
        left: 198,
        top: 200 - i * 65.0,
        child: Row(
          children: [
            Container(width: 22, height: 1, color: Colors.white70),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _small(name.toUpperCase(), color: Colors.white, size: 12),
                Text(
                  role,
                  style: body(
                    size: 10,
                    color: Colors.white.withValues(alpha: .85),
                  ).copyWith(height: 1.3),
                ),
              ],
            ),
          ],
        ),
      ),
    ],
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
      left: 88,
      top: 244,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.orange,
          borderRadius: BorderRadius.circular(3),
        ),
        child: _small('132 × 30', color: Colors.white, size: 9),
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
      left: 50,
      bottom: 30,
      child: _card(
        pad: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _small('+128', color: const Color(0xFF1E8E4E)),
            const SizedBox(width: 8),
            _small('−14', color: AppColors.orange),
            const SizedBox(width: 10),
            Text('6 files', style: body(size: 11).copyWith(height: 1.2)),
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
