import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../links.dart';
import '../theme.dart';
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
    final photo = Reveal(
      child: SizedBox(
        width: 300,
        child: AspectRatio(
          aspectRatio: 4 / 5,
          child: Container(
            color: AppColors.orange,
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              'assets/images/moiz_cutout.png',
              semanticLabel: 'Moiz Rao',
            ),
          ),
        ),
      ),
    );
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading('Shipped real apps', 'My impact through', 'shipped apps'),
        const SizedBox(height: 56),
        Padding(
          padding: EdgeInsets.only(left: wide ? 64 : 0),
          child: photo,
        ),
      ],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Icon(Icons.emergency, size: 56, color: Color(0xFFC9C9C4)),
            ),
            const Reveal(
              child: SizedBox(width: 150, child: ImageSlot(ratio: 4 / 5)),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Reveal(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Text(
              "HI, I'M MOIZ, A FLUTTER AND FULL-STACK DEVELOPER WHO LOVES BUILDING MODERN, SCALABLE AND RESPONSIVE APPS.",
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
          Reveal(child: _Service(s, first: i == 0)),
      ],
    ),
  );
}

class _Service extends StatefulWidget {
  const _Service(this.s, {required this.first});
  final (String, String, String, List<String>) s;
  final bool first;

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
          duration: const Duration(milliseconds: 250),
          style: heavy(
            32,
            color: widget.first || _hover ? AppColors.orange : AppColors.ink,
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
                  const SizedBox(width: 360, child: ImageSlot()),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  number,
                  const SizedBox(height: 16),
                  copy,
                  const SizedBox(height: 24),
                  const ImageSlot(),
                ],
              ),
      ),
    );
  }
}

class Projects extends StatelessWidget {
  const Projects({super.key});

  @override
  Widget build(BuildContext context) {
    final a = _Work(
      'SkillSwap',
      'Product',
      5 / 6,
      onTap: () => open('$github/SkillSwap'),
    );
    const b = _Work('Build Up', 'Fitness', 4 / 5);
    const c = _Work("The Holy Qur'an", 'Open source', 16 / 7);
    const d = _Work('Figma Flutter MCP', 'Tool', 4 / 5);
    final e = _Work(
      'Next project',
      'Coming soon',
      1,
      onTap: () => goTo(context, 'Contact'),
    );
    return Section(
      top: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Heading('Portfolio', 'My', 'projects.'),
          const SizedBox(height: 56),
          if (isWide(context)) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: a),
                const Spacer(flex: 2),
                const Expanded(flex: 4, child: b),
              ],
            ),
            const SizedBox(height: 72),
            c,
            const SizedBox(height: 72),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                const Expanded(flex: 4, child: d),
                const Spacer(flex: 2),
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 140),
                    child: e,
                  ),
                ),
              ],
            ),
          ] else
            for (final w in [a, b, c, d, e])
              Padding(padding: const EdgeInsets.only(bottom: 40), child: w),
          const SizedBox(height: 64),
          EdgeButton('All projects on GitHub', onTap: () => open(github)),
        ],
      ),
    );
  }
}

/// Project card; only cards with somewhere to go are clickable.
class _Work extends StatefulWidget {
  const _Work(this.name, this.kind, this.ratio, {this.onTap});
  final String name, kind;
  final double ratio;
  final VoidCallback? onTap;

  @override
  State<_Work> createState() => _WorkState();
}

class _WorkState extends State<_Work> {
  var _hover = false;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          if (_hover)
            const BoxShadow(
              color: Color(0x14000000),
              blurRadius: 48,
              offset: Offset(0, 24),
            ),
        ],
      ),
      child: Column(
        children: [
          ImageSlot(text: widget.name, ratio: widget.ratio),
          Caption(widget.name, widget.kind),
        ],
      ),
    );
    if (widget.onTap == null) return Reveal(child: card);
    return Reveal(
      child: Semantics(
        button: true,
        label: widget.name,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (v) => setState(() => _hover = v),
          onFocusChange: (v) => setState(() => _hover = v),
          child: card,
        ),
      ),
    );
  }
}

const _steps = [
  (
    Icons.grid_view_rounded,
    'Plan',
    'Screens, data and edge cases mapped out before the first line of code.',
  ),
  (
    Icons.draw_outlined,
    'Design to Flutter',
    'Figma screens rebuilt as reusable, responsive widgets.',
  ),
  (
    Icons.link_rounded,
    'Integrate',
    'Sign-in, database and APIs connected with clean state management.',
  ),
  (
    Icons.rocket_launch_outlined,
    'Ship & improve',
    'Released, then refined from real feedback with clear updates along the way.',
  ),
];

class Process extends StatelessWidget {
  const Process({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final cards = [
      for (final (i, (icon, title, text)) in _steps.indexed)
        Padding(
          padding: EdgeInsets.only(
            top: wide && i.isOdd ? 48 : 0,
            bottom: wide ? 0 : 20,
          ),
          child: Reveal(
            child: Container(
              constraints: const BoxConstraints(minHeight: 330),
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 28),
              color: AppColors.night,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: AppColors.orange, size: 26),
                  const SizedBox(height: 22),
                  Text(
                    title.toUpperCase(),
                    style: label(
                      size: 18,
                      color: Colors.white,
                    ).copyWith(fontWeight: FontWeight.w700, letterSpacing: 0),
                  ),
                  const SizedBox(height: 120),
                  Text(
                    text,
                    style: body(
                      size: 14,
                      color: Colors.white.withValues(alpha: .72),
                    ),
                  ),
                ],
              ),
            ),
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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, c) in cards.indexed) ...[
                  if (i > 0) const SizedBox(width: 20),
                  Expanded(child: c),
                ],
              ],
            )
          else
            ...cards,
        ],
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
                        'assets/images/moiz_cutout.png',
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
                          text: 'Flutter Developer',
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
                'Efficient state management and seamless backend integration keep every app smooth.',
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
