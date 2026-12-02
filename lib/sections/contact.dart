import 'package:flutter/material.dart';

import '../links.dart';
import '../theme.dart';
import '../widgets/ui.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    final pitch = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Tag('Get in touch', dark: true),
        const SizedBox(height: 22),
        const TwoTone("Let's build", 'together', light: true),
        const SizedBox(height: 22),
        const Icon(Icons.emergency, color: AppColors.orange),
        const SizedBox(height: 22),
        Text('APPS THAT SHIP', style: label(color: Colors.white)),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Text(
            "Tell me what you want to build and I'll reply with how I'd approach it.",
            style: body(size: 14, color: Colors.white.withValues(alpha: .78)),
          ),
        ),
      ],
    );
    final card = Container(
      color: Colors.white,
      padding: const EdgeInsets.all(28),
      child: isLive(email) ? const _MailForm() : const _GitHubCard(),
    );
    return Section(
      child: Reveal(
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF2A0F06), Color(0xFF120807), Color(0xFF06191A)],
              stops: [0, .6, 1],
            ),
          ),
          child: Stack(
            children: [
              const Positioned.fill(
                child: _Glow(Alignment(.7, -.6), Color(0xFF0F5C5A)),
              ),
              const Positioned.fill(
                child: _Glow(Alignment(-.6, .8), Color(0xFFA9400F)),
              ),
              Padding(
                padding: EdgeInsets.all(wide ? 64 : 28),
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(width: 400, child: card),
                          const SizedBox(width: 72),
                          Expanded(child: pitch),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [pitch, const SizedBox(height: 40), card],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow(this.center, this.color);
  final Alignment center;
  final Color color;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: RadialGradient(
        center: center,
        radius: .9,
        colors: [color, color.withValues(alpha: 0)],
      ),
    ),
  );
}

/// Shown until a contact email is set in links.dart.
class _GitHubCard extends StatelessWidget {
  const _GitHubCard();

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(
        'Moiz Rao',
        style: body(
          size: 18,
          color: AppColors.ink,
        ).copyWith(fontWeight: FontWeight.w700),
      ),
      Text('Ready to start your app?', style: body(size: 13)),
      const SizedBox(height: 20),
      Text(
        'The quickest way to reach me right now is GitHub.',
        style: body(color: AppColors.ink),
      ),
      const SizedBox(height: 24),
      _DarkButton('Open GitHub', () => open(github)),
    ],
  );
}

/// Name, email and message, sent through the visitor's mail app.
class _MailForm extends StatefulWidget {
  const _MailForm();

  @override
  State<_MailForm> createState() => _MailFormState();
}

class _MailFormState extends State<_MailForm> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _message.dispose();
    super.dispose();
  }

  InputDecoration _field(String hint) => InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: const Color(0xFFF1F1EE),
    border: InputBorder.none,
    focusedBorder: const OutlineInputBorder(
      borderSide: BorderSide(color: AppColors.orange, width: 2),
    ),
  );

  @override
  Widget build(BuildContext context) => Form(
    key: _form,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Moiz Rao',
          style: body(
            size: 18,
            color: AppColors.ink,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        Text('Ready to start your app?', style: body(size: 13)),
        const SizedBox(height: 16),
        TextFormField(
          controller: _name,
          autofillHints: const [AutofillHints.name],
          decoration: _field('Your name'),
          validator: (v) => v!.trim().isEmpty ? 'Add your name' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _message,
          minLines: 4,
          maxLines: 8,
          decoration: _field('Tell me about your project'),
          validator: (v) => v!.trim().isEmpty ? 'Add a short message' : null,
        ),
        const SizedBox(height: 16),
        _DarkButton('Send message', () {
          if (!_form.currentState!.validate()) return;
          open(
            Uri(
              scheme: 'mailto',
              path: email,
              query:
                  'subject=${Uri.encodeComponent('Project from ${_name.text.trim()}')}&body=${Uri.encodeComponent(_message.text.trim())}',
            ).toString(),
          );
        }),
      ],
    ),
  );
}

class _DarkButton extends StatelessWidget {
  const _DarkButton(this.text, this.onTap);
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onTap,
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.night,
      minimumSize: const Size.fromHeight(48),
      shape: const RoundedRectangleBorder(),
    ),
    child: Text(
      text.toUpperCase(),
      style: label(size: 12, color: Colors.white),
    ),
  );
}

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    Widget column(String title, List<(String, VoidCallback)> items) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: body(size: 12, color: AppColors.body)),
        const SizedBox(height: 14),
        for (final (text, onTap) in items)
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text(text, style: body(size: 14, color: AppColors.ink)),
            ),
          ),
      ],
    );
    final about = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text.rich(
            TextSpan(
              children: [
                const TextSpan(
                  text:
                      'Software engineer using AI to build fast, clean Flutter apps that ',
                ),
                TextSpan(
                  text: 'people actually use',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const TextSpan(text: '.'),
              ],
            ),
            style: body(
              size: 22,
              color: AppColors.ink,
            ).copyWith(height: 1.35, fontWeight: FontWeight.w500),
          ),
        ),
        const SizedBox(height: 28),
        InkWell(
          onTap: () => open(github),
          child: Text(
            'github.com/MoizRao00',
            style: body(
              size: 16,
              color: AppColors.ink,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
    final nav = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        column('Navigation', [
          for (final name in sections.keys) (name, () => goTo(context, name)),
        ]),
        const SizedBox(width: 72),
        column('Elsewhere', [('GitHub', () => open(github))]),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Section(
          top: 140,
          child: isWide(context)
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: about),
                    nav,
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [about, const SizedBox(height: 48), nav],
                ),
        ),
        Section(
          top: 40,
          child: ExcludeSemantics(
            child: _ScrollGrow(
              child: Align(
                alignment: Alignment.centerRight,
                child: FittedBox(
                  child: Text(
                    'Moiz Rao',
                    style: heavy(
                      w * .17 > 240 ? 240 : w * .17,
                    ).copyWith(fontWeight: FontWeight.w700, height: .9),
                  ),
                ),
              ),
            ),
          ),
        ),
        Container(
          color: const Color(0xFF0B0B0B),
          padding: const EdgeInsets.all(18),
          child: Text(
            '© 2026 Moiz Rao',
            textAlign: TextAlign.center,
            style: body(size: 12, color: Colors.white.withValues(alpha: .8)),
          ),
        ),
      ],
    );
  }
}

/// Grows [child] from 55% to full size as it scrolls up into view, anchored right.
class _ScrollGrow extends StatelessWidget {
  const _ScrollGrow({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final position = Scrollable.of(context).position;
    final height = MediaQuery.sizeOf(context).height;
    return ListenableBuilder(
      listenable: position,
      child: child,
      builder: (context, child) {
        final box = context.findRenderObject() as RenderBox?;
        if (box == null || !box.hasSize) return child!;
        // 0 when its top edge enters the screen, 1 once all of it is visible.
        final t =
            ((height - box.localToGlobal(Offset.zero).dy) / box.size.height)
                .clamp(0.0, 1.0);
        return Transform.scale(
          scale: .55 + .45 * Curves.easeOutCubic.transform(t),
          alignment: Alignment.bottomRight,
          child: Opacity(opacity: .3 + .7 * t, child: child),
        );
      },
    );
  }
}
