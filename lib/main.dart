import 'package:flutter/material.dart';

import 'sections/contact.dart';
import 'sections/hero.dart';
import 'sections/sections.dart';
import 'theme.dart';
import 'widgets/ui.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Moiz Rao | Software Engineer & Flutter Developer',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    home: const PortfolioHome(),
  );
}

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SingleChildScrollView(
      child: SmoothWheel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeroSection(key: sections['Home']),
            const BuiltWith(),
            Impact(key: sections['About']),
            Services(key: sections['Services']),
            const Process(),
            const Bento(),
            Contact(key: sections['Contact']),
            const Footer(),
          ],
        ),
      ),
    ),
  );
}
