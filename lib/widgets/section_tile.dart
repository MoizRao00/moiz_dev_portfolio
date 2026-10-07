import 'package:flutter/material.dart';

/// 🎯 Reusable title widget for each section (About, Tech Stack, etc.)
class SectionTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color accentColor;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle = "",
    this.accentColor = Colors.tealAccent, // 🟢 default accent color
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Main Title
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        // 🔸 Accent underline
        Container(
          margin: const EdgeInsets.only(top: 4, bottom: 8),
          height: 3,
          width: 60,
          decoration: BoxDecoration(
            color: accentColor,
            borderRadius: BorderRadius.circular(4),
          ),
        ),

        // 📝 Optional Subtitle
        if (subtitle.isNotEmpty)
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.white70,
            ),
          ),
      ],
    );
  }
}
