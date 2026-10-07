import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/techticker.dart';

class TechSection extends StatelessWidget {
  const TechSection({super.key});

  // 🧩 List of your tech logos & names
  final List<Map<String, String>> techStack = const [
    {"name": "Flutter", "asset": "assets/tech/flutter.svg"},
    {"name": "Dart", "asset": "assets/tech/dart.svg"},
    {"name": "Firebase", "asset": "assets/tech/firebase.svg"},
    {"name": "Supabase", "asset": "assets/tech/supabase-icon.svg"},
    {"name": "PostgreSQL", "asset": "assets/tech/postgresql.svg"},
    {"name": "AWS", "asset": "assets/tech/aws.svg"},
    {"name": "Git", "asset": "assets/tech/git.svg"},
    {"name": "Figma", "asset": "assets/tech/figma.svg"},
    {"name": "VS Code", "asset": "assets/tech/vs.svg"},
    {"name": "GitHub", "asset": "assets/tech/github-.svg"},
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    bool isMobile = size.width < 800;

    return Column(
      children: [
        Text(
          "Tech Stack",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 10),
        Container(width: 100, height: 3, color: AppColors.highlight),
        const SizedBox(height: 20),

        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 120,
            vertical: 80,
          ),

          color: AppColors.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🧠 Section Title

              //  Tech Row
              InfiniteTechTicker(techStack: techStack),
            ],
          ),
        ),
      ],
    );
  }
}
