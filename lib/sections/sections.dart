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

  ScrollPosition? _scroll;
  bool _still = false;
  double _screen = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.disableAnimationsOf(context);
    _screen = MediaQuery.sizeOf(context).height;
    _scroll?.removeListener(_update);
    _scroll = Scrollable.maybeOf(context)?.position;
    _scroll?.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  /// Runs the loop only while the strip is on screen.
  void _update() {
    final box = mounted ? context.findRenderObject() as RenderBox? : null;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final run = !_still && top < _screen && top + box.size.height > 0;
    if (run == _c.isAnimating) return;
    run ? _c.repeat() : _c.stop();
  }

  @override
  void dispose() {
    _scroll?.removeListener(_update);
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

/// A short glimpse of shipped apps: intro on the right, all apps in one card.
class Impact extends StatelessWidget {
  const Impact({super.key});

  static const _apps = [
    (
      'Pandoo',
      'Finance',
      'Budgets, spending and balance at a glance.',
      ['app_pandoo_welcome.jpg', 'app_pandoo_home.jpg'],
    ),
    (
      'Build Up',
      'Fitness',
      'Steps, calories and weekly progress insights.',
      ['app_buildup_home.jpg', 'app_buildup_insights.jpg'],
    ),
    (
      'LinguAfrica',
      'Language learning',
      'Playful Portuguese lessons for kids and adults.',
      ['app_lingua_kids.jpg', 'app_lingua_home.jpg'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final intro = Reveal(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              const TextSpan(
                children: [
                  TextSpan(text: "Hi, I'm Moiz. I build modern, scalable "),
                  TextSpan(
                    text: 'Flutter apps',
                    style: TextStyle(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(text: ' and use advanced AI tools to ship them '),
                  TextSpan(
                    text: 'faster.',
                    style: TextStyle(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              style: body(
                size: wide ? 20 : 18,
              ).copyWith(height: 1.4, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            Container(height: 1, color: AppColors.chip),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('10+', style: heavy(44, color: AppColors.orange)),
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    'APPS SHIPPED FOR COMPANIES,\nSTARTUPS AND CLIENTS',
                    style: label(size: 11, color: AppColors.body),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    const heading = Heading('Shipped real apps', 'A glimpse of', 'my apps');
    return Section(
      top: 80,
      bottom: 80,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Expanded(child: heading),
                intro,
              ],
            )
          else ...[
            heading,
            const SizedBox(height: 28),
            intro,
          ],
          const SizedBox(height: 56),
          Reveal(child: _AppsCard(_apps, wide: wide)),
        ],
      ),
    );
  }
}

/// All shipped apps in one dark card, split into columns by hairlines.
/// Each column's screens rise from the bottom of its stage, with its
/// caption underneath; phones stack the columns.
class _AppsCard extends StatelessWidget {
  const _AppsCard(this.apps, {required this.wide});
  final List<(String, String, String, List<String>)> apps;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    const line = ColoredBox(color: Colors.white12);
    final columns = [for (final (i, app) in apps.indexed) _AppColumn(i, app)];
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-.8, 1.2),
          radius: 1.2,
          colors: [Color(0xFF3B1709), AppColors.night],
        ),
      ),
      child: wide
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, c) in columns.indexed) ...[
                    if (i > 0) const SizedBox(width: 1, child: line),
                    Expanded(child: c),
                  ],
                ],
              ),
            )
          : Column(
              children: [
                for (final (i, c) in columns.indexed) ...[
                  if (i > 0) const SizedBox(height: 1, child: line),
                  c,
                ],
              ],
            ),
    );
  }
}

/// One app: two screens on a stage, then number, name, kind and a line
/// about it. On hover the screens rise and the name turns orange.
class _AppColumn extends StatefulWidget {
  const _AppColumn(this.index, this.app);
  final int index;
  final (String, String, String, List<String>) app;

  @override
  State<_AppColumn> createState() => _AppColumnState();
}

class _AppColumnState extends State<_AppColumn> {
  bool _on = false;

  @override
  Widget build(BuildContext context) {
    final (name, kind, about, shots) = widget.app;
    final time = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 600);
    return Semantics(
      label: '$name, $kind app',
      child: MouseRegion(
        // onHover, not onEnter: content scrolling under a still pointer
        // must not trigger it.
        onHover: (_) => _on ? null : setState(() => _on = true),
        onExit: (_) => setState(() => _on = false),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExcludeSemantics(
              child: AspectRatio(
                aspectRatio: 400 / 360,
                child: ClipRect(
                  child: FittedBox(
                    child: SizedBox(
                      width: 400,
                      height: 360,
                      child: Stack(
                        children: [
                          for (final (i, shot) in shots.indexed)
                            AnimatedPositioned(
                              duration: time,
                              curve: Curves.easeOutCubic,
                              left: i == 0 ? 66 : 206,
                              top: (i == 0 ? 46 : 26) - (_on ? 16 : 0),
                              child: appPhone('assets/images/$shot', 0),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Container(height: 1, color: Colors.white12),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 22, 28, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '0${widget.index + 1}',
                        style: label(size: 11, color: AppColors.orange),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AnimatedDefaultTextStyle(
                          duration: time,
                          style: heavy(
                            28,
                            color: _on ? AppColors.orange : Colors.white,
                          ),
                          // One line, shrinking on narrow screens.
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(name.toUpperCase()),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        kind.toUpperCase(),
                        style: label(size: 11, color: Colors.white54),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(about, style: body(size: 14, color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _services = [
  (
    '001',
    'Mobile apps',
    'Cross-platform Flutter apps for Android, iOS and the web from one codebase.',
    ['Flutter', 'Dart', 'Android', 'iOS', 'Web'],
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

/// Services as a list beside one large picture. Hovering, tapping or focusing
/// a service opens its details and swaps the picture; phones stack them all.
class Services extends StatefulWidget {
  const Services({super.key});

  @override
  State<Services> createState() => _ServicesState();
}

class _ServicesState extends State<Services> {
  var _active = 0;

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final list = Column(
      children: [
        for (final (i, s) in _services.indexed)
          Reveal(
            child: _Service(
              s,
              index: i,
              open: !wide || i == _active,
              art: !wide,
              onActivate: () => setState(() => _active = i),
            ),
          ),
      ],
    );
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 56),
            child: Heading('What I do', 'Flutter apps', 'built for your idea'),
          ),
          if (wide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: list),
                const SizedBox(width: 56),
                Expanded(
                  flex: 4,
                  child: Reveal(
                    child: AnimatedSwitcher(
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 700),
                      switchInCurve: Curves.easeOutQuart,
                      switchOutCurve: Curves.easeInQuad,
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: ScaleTransition(
                          scale: Tween(begin: .985, end: 1.0).animate(a),
                          child: child,
                        ),
                      ),
                      child: ServiceArt(_active, key: ValueKey(_active)),
                    ),
                  ),
                ),
              ],
            )
          else
            list,
        ],
      ),
    );
  }
}

class _Service extends StatelessWidget {
  const _Service(
    this.s, {
    required this.index,
    required this.open,
    required this.art,
    required this.onActivate,
  });
  final (String, String, String, List<String>) s;
  final int index;
  final bool open, art;
  final VoidCallback onActivate;

  @override
  Widget build(BuildContext context) {
    final (no, title, text, chips) = s;
    final time = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 550);
    final details = Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Text(text, style: body()),
          ),
          const SizedBox(height: 16),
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
          if (art) ...[const SizedBox(height: 24), ServiceArt(index)],
        ],
      ),
    );
    // MouseRegion.onHover fires only when the mouse itself moves, not when the
    // page scrolls under a still mouse; InkWell.onHover would open rows mid-scroll
    // and make the page jump.
    return MouseRegion(
      onHover: (_) => onActivate(),
      child: InkWell(
        onTap: onActivate,
        onFocusChange: (v) => v ? onActivate() : null,
        hoverColor: Colors.transparent,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 22),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0x1A111111))),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 70,
                child: Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    no,
                    style: label(
                      color: open ? AppColors.orange : AppColors.mute,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: time,
                      curve: Curves.easeOutQuart,
                      style: heavy(
                        isWide(context) ? 34 : 26,
                        color: open ? AppColors.ink : AppColors.mute,
                      ).copyWith(height: 1.1),
                      child: Text(title.toUpperCase()),
                    ),
                    AnimatedSize(
                      duration: time,
                      curve: Curves.easeOutQuart,
                      alignment: Alignment.topLeft,
                      child: AnimatedOpacity(
                        duration: time,
                        curve: Curves.easeOutQuart,
                        opacity: open ? 1 : 0,
                        child: open
                            ? details
                            : const SizedBox(width: double.infinity),
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                duration: time,
                curve: Curves.easeOutQuart,
                turns: open ? .125 : 0,
                child: Icon(
                  Icons.add,
                  size: 22,
                  color: open ? AppColors.orange : AppColors.mute,
                ),
              ),
            ],
          ),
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
      top: 80,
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
    final d = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 500);
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: d,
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
                  duration: d,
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
    final top = [
      _Card(
        title: 'Available now',
        color: AppColors.night,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            // Line breaks, not a max width: ConstrainedBox reports the
            // wrong intrinsic height to the bento's IntrinsicHeight rows.
            Text.rich(
              TextSpan(
                text: 'OPEN TO FULL-TIME${wide ? '\n' : ' '}FLUTTER ROLES ',
                children: [
                  TextSpan(
                    text: 'AND${wide ? '\n' : ' '}CLIENT PROJECTS.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: .45),
                    ),
                  ),
                ],
              ),
              style: heavy(wide ? 44 : 34, color: Colors.white),
            ),
            const SizedBox(height: 40),
            // Wrap: on phones the button drops below the name instead of
            // squeezing it.
            Wrap(
              spacing: 24,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipOval(
                      child: Container(
                        width: 44,
                        height: 44,
                        color: AppColors.orange,
                        child: Image.asset(
                          'assets/images/moiz_avatar.png',
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Moiz Rao\n',
                              style: body(
                                size: 14,
                                color: Colors.white,
                              ).copyWith(fontWeight: FontWeight.w700),
                            ),
                            const TextSpan(text: 'Software Engineer'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                EdgeButton("Let's talk", onTap: () => goTo(context, 'Contact')),
              ],
            ),
          ],
        ),
      ),
      const _Card(
        title: 'Experience',
        value: '3+',
        color: AppColors.orange,
        child: Text(
          'Years building production Flutter apps, in company teams and for clients worldwide.',
        ),
      ),
    ];
    final bottom = [
      const _Card(
        title: 'Right now',
        value: '2',
        child: Text('Companies I build Flutter apps with today.'),
      ),
      const _Card(
        title: 'Open source',
        value: '40+',
        child: Text(
          'Public repositories on GitHub, from apps to developer tools.',
        ),
      ),
      _Card(
        title: 'Fast & reliable',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            const Icon(Icons.bolt, color: AppColors.orange, size: 40),
            const SizedBox(height: 18),
            const Text(
              'AI tools take the routine work, so more of my time goes into clean architecture, smooth performance and clear communication.',
            ),
          ],
        ),
      ),
    ];
    // Each card rises a beat after the one before it.
    Widget reveal(int i, Widget card) => Reveal(
      delay: Duration(milliseconds: 90 * i),
      child: card,
    );
    Widget row(List<Widget> cards, List<int> flex, int start) =>
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, card) in cards.indexed) ...[
                if (i > 0) gap,
                Expanded(flex: flex[i], child: reveal(start + i, card)),
              ],
            ],
          ),
        );
    return Section(
      top: 80,
      bottom: 80,
      child: wide
          ? Column(
              children: [
                row(top, [7, 5], 0),
                gap,
                row(bottom, [1, 1, 1], 2),
              ],
            )
          : Column(
              children: [
                for (final (i, card) in [...top, ...bottom].indexed) ...[
                  if (i > 0) gap,
                  reveal(0, card),
                ],
              ],
            ),
    );
  }
}

/// Bento card. Text turns white on dark or orange backgrounds.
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
  Widget build(BuildContext context) {
    final ink = color.computeLuminance() < .4 ? Colors.white : AppColors.ink;
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.all(32),
      child: DefaultTextStyle(
        style: body(
          size: 14,
          color: ink == Colors.white
              ? Colors.white.withValues(alpha: .78)
              : AppColors.body,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null)
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: color == AppColors.orange
                          ? Colors.white
                          : AppColors.orange,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    title!.toUpperCase(),
                    style: label(size: 12, color: ink),
                  ),
                ],
              ),
            if (value != null) ...[
              const SizedBox(height: 48),
              Text(
                value!,
                style: heavy(
                  72,
                  color: ink,
                ).copyWith(fontWeight: FontWeight.w700, height: 1),
              ),
              const SizedBox(height: 14),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
