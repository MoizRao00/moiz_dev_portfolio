import 'package:flutter/material.dart';
import 'theme.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/tech_section.dart';
import 'sections/stats_section.dart';
import 'sections/projects_section.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moiz Rao | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatelessWidget {
  const PortfolioHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: const SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeroSection(),
            TechSection(),
            StatsSection(),
            ProjectsSection(),
            AboutSection(),
          ],
        ),
      ),
    );
  }
}
