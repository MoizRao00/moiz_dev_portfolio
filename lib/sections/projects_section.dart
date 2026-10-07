import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';

/// 🖱️ Custom Scroll Behavior to enable mouse drag-to-swipe on Web and Desktop
class MouseDragScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final List<Map<String, dynamic>> projects = [
      {
        "title": "SkillSwap",
        "type": "Product",
        "description":
            "A Firebase-based platform where users exchange skills and chat in real-time. Features include instant messaging and personalized user profiles.",
        "tech": ["Flutter", "Firebase", "Node.js"],
        "images": [
          "assets/images/skillswap1.jpg",
          "assets/images/skillswap2.jpg",
          "assets/images/skillswap3.jpg",
          "assets/images/skillswap4.jpg",
        ],
        "links": [
          {"name": "GitHub", "icon": Icons.code, "url": "https://github.com/MoizRao00/SkillSwap"},
          {"name": "Web", "icon": Icons.language, "url": "#"},
        ],
      },
      {
        "title": "Build Up",
        "type": "Project",
        "description": "Fitness Tracking App with Google Health integration and personalized workout plans.",
        "tech": ["Flutter", "Dart", "Google Health"],
        "images": [
          "assets/images/buildup1.jpeg",
          "assets/images/buildup2.jpeg",
          "assets/images/buildup3.jpeg",
        ],
        "links": [
          {"name": "Play Store", "icon": Icons.play_arrow_rounded, "url": "#"},
        ],
      },
      {
        "title": "The Holy Qur'an",
        "type": "Open Source",
        "description": "A comprehensive Qur'an application with multiple translations and recitations.",
        "tech": ["Flutter", "BLoC", "SQLite"],
        "images": [
          "assets/images/skillswap1.jpg", 
          "assets/images/skillswap2.jpg",
        ],
        "links": [
          {"name": "Play", "icon": Icons.play_arrow_rounded, "url": "#"},
          {"name": "Web", "icon": Icons.language, "url": "#"},
          {"name": "GitHub", "icon": Icons.code, "url": "#"},
        ],
      },
      {
        "title": "Figma Flutter MCP",
        "type": "Open Source",
        "description": "A tool to convert Figma designs directly into Flutter code components.",
        "tech": ["Dart", "Figma API", "Node.js"],
        "images": [
          "assets/images/skillswap3.jpg", 
          "assets/images/skillswap4.jpg",
        ],
        "links": [
          {"name": "GitHub", "icon": Icons.code, "url": "#"},
          {"name": "Package", "icon": Icons.grid_view_rounded, "url": "#"},
        ],
      },
    ];

    return Container(
      width: double.infinity,
      color: isDark ? AppColors.background : Colors.grey[50],
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Featured Projects",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                      letterSpacing: 1.2,
                    ),
              ),
              const SizedBox(height: 12),
              Container(
                width: 70,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.highlight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 60),

              // 🚀 Projects Layout Grid
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: projects.map((project) {
                  return ProjectCard(
                    project: project,
                    isDark: isDark,
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  final bool isDark;

  const ProjectCard({super.key, required this.project, required this.isDark});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final String title = widget.project["title"] as String;
    final String type = widget.project["type"] as String;
    final List<String> images = (widget.project["images"] as List).cast<String>();
    final List<Map<String, dynamic>> links = 
        (widget.project["links"] as List).cast<Map<String, dynamic>>();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _showProjectPreview(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 300,
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E), // Dark card background from reference
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered ? AppColors.highlight.withValues(alpha: 0.3) : Colors.white.withValues(alpha: 0.05),
              width: 1,
            ),
            boxShadow: [
              if (_isHovered)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🖼️ Image Preview with Badge and Bottom Blur Fade
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 1.5,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.asset(
                        images[0],
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                  // Type Badge (top left)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _getBadgeColor(type).withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        type,
                        style: TextStyle(
                          color: _getBadgeColor(type),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  // Bottom gradient fade (The "Blurness" at bottom)
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color(0xFF1E1E1E).withValues(alpha: 0.1),
                            const Color(0xFF1E1E1E),
                          ],
                          stops: const [0.5, 0.8, 1.0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Action Links at the bottom
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: links.map((link) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2A2A2A),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(link["icon"] as IconData, size: 14, color: AppColors.highlight),
                              const SizedBox(width: 8),
                              Text(
                                link["name"] as String,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getBadgeColor(String type) {
    if (type.contains("Product")) return Colors.orangeAccent;
    if (type.contains("Open Source")) return Colors.greenAccent;
    return Colors.blueAccent;
  }

  void _showProjectPreview(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Dismiss",
      barrierColor: Colors.black.withValues(alpha: 0.9),
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ProjectPreviewDialog(project: widget.project);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutQuart,
            ),
            child: child,
          ),
        );
      },
    );
  }
}

class ProjectPreviewDialog extends StatefulWidget {
  final Map<String, dynamic> project;

  const ProjectPreviewDialog({super.key, required this.project});

  @override
  State<ProjectPreviewDialog> createState() => _ProjectPreviewDialogState();
}

class _ProjectPreviewDialogState extends State<ProjectPreviewDialog> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> images = (widget.project["images"] as List).cast<String>();
    final String title = widget.project["title"] as String;
    final String description = widget.project["description"] as String;
    final List<String> tech = (widget.project["tech"] as List).cast<String>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // Background click-to-close
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(color: Colors.transparent),
          ),
          
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 📱 Realistic Phone Mockup for portrait screenshots
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 380),
                    child: AspectRatio(
                      aspectRatio: 9 / 19.5,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(48),
                          border: Border.all(color: Colors.white24, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.highlight.withValues(alpha: 0.2),
                              blurRadius: 50,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(38),
                              child: ScrollConfiguration(
                                behavior: MouseDragScrollBehavior(),
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: images.length,
                                  onPageChanged: (i) => setState(() => _currentPage = i),
                                  itemBuilder: (context, index) {
                                    return Image.asset(images[index], fit: BoxFit.cover);
                                  },
                                ),
                              ),
                            ),
                            // Bezel Hardware Details
                            Positioned(
                              top: 10,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(
                                  width: 60,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 8,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(
                                  width: 80,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: Colors.white24,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Project Details
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Column(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Tech Badges
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: tech.map((t) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.highlight.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.highlight.withValues(alpha: 0.2)),
                              ),
                              child: Text(
                                t,
                                style: const TextStyle(
                                  color: AppColors.highlight,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        
                        const SizedBox(height: 40),
                        // Pagination Dots
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(images.length, (index) {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentPage == index ? 28 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _currentPage == index ? AppColors.highlight : Colors.white24,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 50),
                        // Close button
                        TextButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.keyboard_arrow_down_rounded),
                          label: const Text("Close Preview"),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white60,
                            textStyle: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Top Corner Close Button
          Positioned(
            top: 40,
            right: 40,
            child: IconButton(
              icon: const Icon(Icons.close_rounded, color: Colors.white54, size: 32),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
