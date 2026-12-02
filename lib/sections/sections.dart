import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme.dart';
import '../widgets/service_art.dart';
import '../widgets/ui.dart';

const _tech = {
  'Flutter': 'flutter.svg',
  'Dart': 'dart.svg',
  'Firebase': 'firebase.svg',
  'Supabase': 'supabase-icon.svg',
  'PostgreSQL': 'postgresql.svg',
  'AWS': 'aws.svg',
  'Git': 'git.svg',
  'Figma': 'figma.svg',
  'VS Code': 'vs.svg',
  'GitHub': 'github-.svg',
};

const _grey = ColorFilter.matrix([
  .3, .59, .11, 0, 0, //
  .3, .59, .11, 0, 0, //
  .3, .59, .11, 0, 0, //
  0, 0, 0, .7, 0,
]);

/// "Built with" strip: the tech logos scroll past in a loop.
class BuiltWith extends StatelessWidget {
  const BuiltWith({super.key});

  @override
  Widget build(BuildContext context) {
    final title = SizedBox(
      width: 130,
      child: Text('BUILT WITH MY EVERYDAY STACK', style: label()),
    );
    return Section(
      top: 36,
      bottom: 36,
      child: isWide(context)
          ? Row(
              children: [
                title,
                const SizedBox(width: 48),
                const Expanded(child: _Marquee()),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [title, const SizedBox(height: 20), const _Marquee()],
            ),
    );
  }
}

class _Marquee extends StatefulWidget {
  const _Marquee();

  @override
  State<_Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<_Marquee>
    with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 36),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context) ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      for (final e in _tech.entries)
        Padding(
          padding: const EdgeInsets.only(right: 64),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/tech/${e.value}',
                width: 28,
                height: 28,
                colorFilter: _grey,
              ),
              const SizedBox(width: 10),
              Text(
                e.key,
                style: heavy(
                  20,
                  color: const Color(0xFF77776F),
                ).copyWith(fontWeight: FontWeight.w700, letterSpacing: -.4),
              ),
            ],
          ),
        ),
    ];
    return SizedBox(
      height: 40,
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: [0, .12, .88, 1],
        ).createShader(r),
        child: ClipRect(
          child: OverflowBox(
            maxWidth: double.infinity,
            alignment: Alignment.centerLeft,
            // Two copies side by side; sliding by half the row loops seamlessly.
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, child) => FractionalTranslation(
                translation: Offset(-_c.value / 2, 0),
                child: child,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [...items, ...items],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Impact extends StatelessWidget {
  const Impact({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    const left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Heading('Shipped real apps', 'My impact through', 'shipped apps'),
        SizedBox(height: 56),
        Reveal(child: _AppFan()),
      ],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Text(
              "HI, I'M MOIZ, A SOFTWARE ENGINEER WHO BUILDS MODERN, SCALABLE FLUTTER APPS AND WORKS WITH ADVANCED AI TOOLS TO DELIVER THEM FASTER.",
              style: label(),
            ),
          ),
        ),
        const SizedBox(height: 40),
        Reveal(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
            child: const Column(
              children: [
                _Stat(
                  '25+',
                  'Projects completed',
                  'From first sketch to a working app, across mobile, desktop and web.',
                ),
                Divider(height: 1, color: Color(0x1A111111)),
                _Stat(
                  '10+',
                  'Happy clients',
                  'Clear communication from the first call to the final build.',
                ),
              ],
            ),
          ),
        ),
      ],
    );
    return Section(
      top: 120,
      bottom: 140,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 115, child: left),
                const SizedBox(width: 64),
                Expanded(
                  flex: 100,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: right,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [left, const SizedBox(height: 56), right],
            ),
    );
  }
}

/// Four of Moiz's shipped apps, fanned out on the hero's orange. On hover the
/// fan opens and each phone straightens.
class _AppFan extends StatefulWidget {
  const _AppFan();

  @override
  State<_AppFan> createState() => _AppFanState();
}

class _AppFanState extends State<_AppFan> {
  bool _open = false;

  static const _apps = [
    ('Pandoo', 'pandoo1.jpeg'),
    ('Build Up', 'buildup1.jpeg'),
    ('SkillSwap', 'skillswap1.jpg'),
    ('StudyMate', 'studymate1.jpeg'),
  ];

  @override
  Widget build(BuildContext context) {
    final time = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 700);
    return Semantics(
      label: 'Screens from Pandoo, Build Up, SkillSwap and StudyMate',
      child: MouseRegion(
        onEnter: (_) => setState(() => _open = true),
        onExit: (_) => setState(() => _open = false),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExcludeSemantics(
              child: AspectRatio(
                aspectRatio: 16 / 11,
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(-.6, -.8),
                      radius: 1.4,
                      colors: [
                        Color(0xFFF2A27E),
                        AppColors.orange,
                        Color(0xFF9E3C15),
                      ],
                      stops: [0, .55, 1],
                    ),
                  ),
                  child: ClipRect(
                    child: FittedBox(
                      child: SizedBox(
                        width: 640,
                        height: 440,
                        child: Stack(
                          children: [
                            for (final (i, (_, shot)) in _apps.indexed)
                              AnimatedPositioned(
                                duration: time,
                                curve: Curves.easeOutCubic,
                                // Outer phones sit lower, so the fan arcs.
                                left: 70 + i * (_open ? 130.0 : 115.0),
                                top: (i == 0 || i == 3 ? 110 : 70) -
                                    (_open ? 24 : 0),
                                child: AnimatedRotation(
                                  duration: time,
                                  curve: Curves.easeOutCubic,
                                  turns: _open ? 0 : (i - 1.5) * .02,
                                  child: appPhone('assets/images/$shot', 0),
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
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Wrap(
                spacing: 24,
                runSpacing: 8,
                children: [
                  for (final (name, _) in _apps)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Dot(),
                        const SizedBox(width: 8),
                        Text(name.toUpperCase(), style: label(size: 12)),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.value, this.title, this.text);
  final String value, title, text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 22),
    child: Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(
            value,
            style: heavy(52).copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Dot(),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(title.toUpperCase(), style: label(size: 12)),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(text, style: body(size: 14)),
            ],
          ),
        ),
      ],
    ),
  );
}

const _services = [
  (
    '001',
    'Mobile apps',
    'Cross-platform Flutter apps for Android, iOS and desktop from one codebase.',
    ['Flutter', 'Dart', 'Android', 'iOS', 'Desktop'],
  ),
  (
    '002',
    'Backend integration',
    'Firebase, Supabase and Node.js backends wired in, with sign-in, data and real-time chat.',
    ['Firebase', 'Supabase', 'Node.js', 'PostgreSQL', 'REST APIs'],
  ),
  (
    '003',
    'Clean architecture',
    'Efficient state management and a clear structure that keep apps smooth as they grow.',
    ['State management', 'Clean architecture', 'Responsive UI'],
  ),
  (
    '004',
    'Design to code',
    'Figma designs turned into faithful, reusable Flutter widgets.',
    ['Figma', 'Custom widgets', 'Animations'],
  ),
  (
    '005',
    'AI-assisted development',
    'Advanced AI tools speed up planning, coding, testing and reviews, so you get working builds sooner without cutting corners.',
    ['AI coding tools', 'MCP', 'Automated tests', 'Rapid prototypes'],
  ),
];

class Services extends StatelessWidget {
  const Services({super.key});

  @override
  Widget build(BuildContext context) => Section(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: isWide(context) ? 190 : 0, bottom: 56),
          child: const Heading(
            'What I do',
            'Flutter apps',
            'built for your idea',
          ),
        ),
        for (final (i, s) in _services.indexed)
          Reveal(child: _Service(s, index: i)),
      ],
    ),
  );
}

class _Service extends StatefulWidget {
  const _Service(this.s, {required this.index});
  final (String, String, String, List<String>) s;
  final int index;

  @override
  State<_Service> createState() => _ServiceState();
}

class _ServiceState extends State<_Service> {
  var _hover = false;

  @override
  Widget build(BuildContext context) {
    final (no, title, text, chips) = widget.s;
    final number = SizedBox(
      width: 150,
      child: Row(
        children: [
          const Icon(Icons.emergency, size: 13, color: AppColors.orange),
          const SizedBox(width: 8),
          Text(no, style: label()),
        ],
      ),
    );
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          style: heavy(
            32,
            color: widget.index == 0 || _hover
                ? AppColors.orange
                : AppColors.ink,
          ).copyWith(height: 1.1),
          child: Text(title.toUpperCase()),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Text(text, style: body()),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final c in chips)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                color: AppColors.chip,
                child: Text(c, style: body(size: 12, color: AppColors.ink)),
              ),
          ],
        ),
      ],
    );
    final wide = isWide(context);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 48),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0x1A111111))),
        ),
        child: wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  number,
                  const SizedBox(width: 40),
                  Expanded(child: copy),
                  const SizedBox(width: 40),
                  SizedBox(
                    width: 360,
                    child: ServiceArt(widget.index, hover: _hover),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  number,
                  const SizedBox(height: 16),
                  copy,
                  const SizedBox(height: 24),
                  ServiceArt(widget.index, hover: _hover),
                ],
              ),
      ),
    );
  }
}

const _steps = [
  (
    Icons.grid_view_rounded,
    'Plan',
    'Screens, data and edge cases mapped out, with AI helping me explore options before the first line of code.',
    ['User flows', 'Data model', 'Scope'],
  ),
  (
    Icons.draw_outlined,
    'Design to Flutter',
    'Figma screens rebuilt as reusable, responsive widgets, with AI tools handling the routine code.',
    ['Widgets', 'Responsive', 'Animations'],
  ),
  (
    Icons.link_rounded,
    'Integrate',
    'Sign-in, database and APIs connected with clean state management.',
    ['Auth', 'Database', 'APIs'],
  ),
  (
    Icons.rocket_launch_outlined,
    'Ship & improve',
    'Released, then refined from real feedback with clear updates along the way.',
    ['Store release', 'Feedback', 'Updates'],
  ),
];

/// Four steps on a timeline: a dot per step on one orange line, then the card.
class Process extends StatelessWidget {
  const Process({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final steps = [
      for (final (i, step) in _steps.indexed)
        Reveal(
          delay: Duration(milliseconds: 150 * i),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: AppColors.orange,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.paper, width: 3),
                    ),
                  ),
                  // Page-coloured backing breaks the timeline around the label.
                  Container(
                    color: AppColors.paper,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text('STEP 0${i + 1}', style: label(size: 11)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Side by side, every card takes the row's full height.
              if (wide) Expanded(child: _Step(i, step)) else _Step(i, step),
            ],
          ),
        ),
    ];
    return Section(
      top: 160,
      child: Column(
        children: [
          const Heading(
            'My process',
            'How I build',
            'apps that ship',
            center: true,
          ),
          const SizedBox(height: 64),
          if (wide)
            Stack(
              children: [
                // The line the step dots sit on.
                Positioned(
                  left: 6,
                  right: 0,
                  top: 9,
                  child: Container(
                    height: 1,
                    color: AppColors.orange.withValues(alpha: .4),
                  ),
                ),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, step) in steps.indexed) ...[
                        if (i > 0) const SizedBox(width: 20),
                        Expanded(child: step),
                      ],
                    ],
                  ),
                ),
              ],
            )
          else
            for (final step in steps)
              Padding(padding: const EdgeInsets.only(bottom: 28), child: step),
        ],
      ),
    );
  }
}

class _Step extends StatefulWidget {
  const _Step(this.index, this.step);
  final int index;
  final (IconData, String, String, List<String>) step;

  @override
  State<_Step> createState() => _StepState();
}

class _StepState extends State<_Step> {
  var _hover = false;

  @override
  Widget build(BuildContext context) {
    final (icon, title, text, chips) = widget.step;
    final white = Colors.white;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hover ? -8 : 0, 0),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: AppColors.night,
          border: Border(
            top: BorderSide(
              color: _hover ? AppColors.orange : white.withValues(alpha: .1),
              width: 3,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.orange.withValues(alpha: .14),
                    border: Border.all(
                      color: AppColors.orange.withValues(alpha: .5),
                    ),
                  ),
                  child: Icon(icon, color: AppColors.orange, size: 22),
                ),
                const Spacer(),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  style: heavy(
                    52,
                    color: _hover
                        ? AppColors.orange
                        : white.withValues(alpha: .12),
                  ),
                  child: Text('0${widget.index + 1}'),
                ),
              ],
            ),
            const SizedBox(height: 56),
            Text(
              title.toUpperCase(),
              style: label(
                size: 18,
                color: white,
              ).copyWith(fontWeight: FontWeight.w700, letterSpacing: 0),
            ),
            const SizedBox(height: 12),
            Text(
              text,
              style: body(size: 14, color: white.withValues(alpha: .72)),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final c in chips)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: white.withValues(alpha: .16)),
                    ),
                    child: Text(
                      c,
                      style: body(size: 11, color: white.withValues(alpha: .8)),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Bento extends StatelessWidget {
  const Bento({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    const gap = SizedBox(width: 20, height: 20);
    final available = Reveal(
      child: _Card(
        title: 'Available now',
        color: const Color(0xFFFCEEE8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Text(
              'Open to full-time Flutter roles and freelance projects.',
              style: body(size: 26, color: AppColors.ink).copyWith(
                fontWeight: FontWeight.w600,
                height: 1.25,
                letterSpacing: -.5,
              ),
            ),
            const SizedBox(height: 40),
            InkWell(
              onTap: () => goTo(context, 'Contact'),
              child: Row(
                children: [
                  ClipOval(
                    child: Container(
                      width: 44,
                      height: 44,
                      color: AppColors.orange,
                      child: Image.asset(
                        'assets/images/moiz_me.png',
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Moiz Rao\n',
                          style: body(
                            size: 14,
                            color: AppColors.ink,
                          ).copyWith(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(
                          text: 'Software Engineer',
                          style: body(size: 14),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    final stats = [
      const Reveal(
        child: _Card(
          title: 'Experience',
          value: '3+',
          child: Text('Years building production apps with Flutter and Dart.'),
        ),
      ),
      const Reveal(
        child: _Card(
          title: 'Open source',
          value: '40+',
          child: Text(
            'Public repositories on GitHub, from apps to developer tools.',
          ),
        ),
      ),
    ];
    final side = [
      const Reveal(child: ImageSlot(ratio: 5 / 4)),
      Reveal(
        child: _Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.bolt, color: AppColors.orange),
              const SizedBox(height: 14),
              Text('FAST & RELIABLE', style: label(size: 13)),
              const SizedBox(height: 6),
              const Text(
                'AI tools take the routine work, so more of my time goes into clean architecture, smooth performance and clear communication.',
              ),
            ],
          ),
        ),
      ),
    ];
    return Section(
      top: 140,
      bottom: 140,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 10,
                  child: Column(children: [stats[0], gap, stats[1]]),
                ),
                gap,
                Expanded(flex: 11, child: available),
                gap,
                Expanded(
                  flex: 11,
                  child: Column(children: [side[0], gap, side[1]]),
                ),
              ],
            )
          : Column(
              children: [
                stats[0],
                gap,
                stats[1],
                gap,
                available,
                gap,
                side[0],
                gap,
                side[1],
              ],
            ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({
    this.title,
    this.value,
    required this.child,
    this.color = Colors.white,
  });
  final String? title, value;
  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: color,
    padding: const EdgeInsets.all(28),
    child: DefaultTextStyle(
      style: body(size: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Row(
              children: [
                const Dot(),
                const SizedBox(width: 8),
                Text(title!.toUpperCase(), style: label(size: 12)),
              ],
            ),
          if (value != null) ...[
            const SizedBox(height: 48),
            Text(
              value!,
              style: heavy(64).copyWith(fontWeight: FontWeight.w700, height: 1),
            ),
            const SizedBox(height: 14),
          ],
          child,
        ],
      ),
    ),
  );
}
