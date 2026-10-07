import 'package:flutter/material.dart';
import '../theme.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});
  final List<Map<String, String>> techStack = const [
    {"name": "Flutter", "asset": "assets/tech/flutter.svg"},
    {"name": "Dart", "asset": "assets/tech/dart.svg"},
    {"name": "Firebase", "asset": "assets/tech/firebase.svg"},
    {"name": "Supabase", "asset": "assets/tech/supabase.svg"},
    {"name": "PostgreSQL", "asset": "assets/tech/postgresql.svg"},
    {"name": "AWS", "asset": "assets/tech/aws.svg"},
    {"name": "Git", "asset": "assets/tech/git.svg"},
    {"name": "Figma", "asset": "assets/tech/figma.svg"},
    {"name": "VS Code", "asset": "assets/tech/vscode.svg"},
    {"name": "GitHub", "asset": "assets/tech/github.svg"},
  ];
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    bool isMobile = size.width < 800;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 120,
        vertical: 100,
      ),
      color: AppColors.background,
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          // 🧩 Section Title
          Text(
            "About Me",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: 60,
            height: 3,
            color: AppColors.highlight,
          ),
          const SizedBox(height: 30),

          // 🧑‍💼 About Text
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Text(
              "I'm Moiz Rao, a passionate Flutter and Full-Stack Developer who loves building "
                  "modern, scalable, and responsive applications. My focus is on creating "
                  "user-friendly digital experiences using technologies like Flutter, Firebase, and Node.js. "
                  "I enjoy bringing ideas to life through clean code and thoughtful design.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white70,
                height: 1.6,
              ),
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
            ),
          ),
          const SizedBox(height: 40),

          // ✅ Highlights Section
          Wrap(
            spacing: 40,
            runSpacing: 20,
            alignment:
            isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              _buildPoint(Icons.check_circle, "3+ Flutter Apps Published"),
              _buildPoint(Icons.check_circle, "Firebase & Supabase Integration"),
              _buildPoint(Icons.check_circle, "Full-Stack (Node.js + Flutter) Experience"),
              _buildPoint(Icons.check_circle, "Clean Architecture & Responsive UI"),
              _buildPoint(Icons.check_circle, "Passion for Scalable App Design"),
            ],
          ),
          const SizedBox(height: 60),

          // 📄 Resume Button
          Center(
            child: OutlinedButton(
              onPressed: () {
                // TODO: add resume link
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.accent, width: 2),
                foregroundColor: AppColors.accent,
                padding:
                const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "View Resume",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ✅ Helper widget for points
  Widget _buildPoint(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.greenAccent, size: 22),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}
