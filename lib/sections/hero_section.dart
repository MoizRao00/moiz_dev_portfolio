import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../widgets/liquid_glass_button.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      // Ensure the container is at least the height of the screen
      constraints: BoxConstraints(minHeight: size.height),
      width: size.width,
      // Center the content within the full-height container
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(
        horizontal: size.width > 800 ? 120 : 24,
        vertical: 40, // Uniform padding
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isMobile = constraints.maxWidth < 800;

          return Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                flex: isMobile ? 0 : 5,
                fit: isMobile ? FlexFit.loose : FlexFit.tight,
                child: Column(
                  mainAxisSize: MainAxisSize.min, // Center the content as a group
                  crossAxisAlignment: isMobile
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),
                    // Avatar with Curved Text
                    Center(
                      child: Builder(
                        builder: (context) {
                          final double imgSize = isMobile ? 250 : 320;
                          final double imgRadius = imgSize / 2;

                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(imgRadius),
                                child: Image.asset(
                                  'assets/images/moiz.png',
                                  height: imgSize,
                                  width: imgSize,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              CustomPaint(
                                size: Size(imgSize + 80, imgSize + 80),
                                painter: CurvedTextPainter(
                                  text: 'MOIZ RAO',
                                  radius: imgRadius + 18,
                                  textStyle: GoogleFonts.getFont(
                                    'Bodoni Moda',
                                    textStyle: TextStyle(
                                      fontSize: isMobile ? 22 : 28,
                                      color: const Color(0xFF00FF88),
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 6.0,
                                    ),
                                  ),
                                ),
                              ),
                              CustomPaint(
                                size: Size(imgSize + 80, imgSize + 80),
                                painter: CurvedTextPainter(
                                  text: 'FLUTTER DEVELOPER',
                                  radius: imgRadius + 18,
                                  isTop: false,
                                  textStyle: TextStyle(
                                    fontSize: isMobile ? 14 : 15,
                                    color: AppColors.highlight,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 4.0,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "I build fast cross-platform applications for mobile and desktop environments. I implement efficient state management to ensure smooth application performance. I perform seamless backend integration. I maintain clear communication to meet your project requirements.",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                      textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    ),
                    const SizedBox(height: 30),

                    // Action Buttons
                    Wrap(
                      spacing: 16,
                      runSpacing: 12,
                      alignment: isMobile
                          ? WrapAlignment.center
                          : WrapAlignment.start,
                      children: [
                        LiquidGlassButton(
                          onPressed: () {},
                          text: "Hire Me",
                          accentColor: AppColors.accent,
                        ),
                        LiquidGlassButton(
                          onPressed: () {},
                          text: "View Projects",
                          accentColor: AppColors.highlight,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class CurvedTextPainter extends CustomPainter {
  final String text;
  final double radius;
  final TextStyle textStyle;
  final bool isTop;

  CurvedTextPainter({
    required this.text,
    required this.radius,
    required this.textStyle,
    this.isTop = true,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (text.isEmpty) return;

    final center = Offset(size.width / 2, size.height / 2);

    double totalAngle = 0;
    List<double> charAngles = [];

    for (int i = 0; i < text.length; i++) {
      final TextSpan span = TextSpan(text: text[i], style: textStyle);
      final TextPainter tp = TextPainter(
        text: span,
        textDirection: TextDirection.ltr,
      );
      tp.layout();

      final double charAngle = tp.width / radius;
      charAngles.add(charAngle);
      totalAngle += charAngle;
    }

    final double baseAngle = isTop ? -math.pi / 2 : math.pi / 2;
    double currentAngle = isTop
        ? baseAngle - (totalAngle / 2)
        : baseAngle + (totalAngle / 2);

    for (int i = 0; i < text.length; i++) {
      final double halfCharAngle = charAngles[i] / 2;

      if (isTop) {
        currentAngle += halfCharAngle;
      } else {
        currentAngle -= halfCharAngle;
      }

      final double x = center.dx + radius * math.cos(currentAngle);
      final double y = center.dy + radius * math.sin(currentAngle);

      final TextSpan span = TextSpan(text: text[i], style: textStyle);
      final TextPainter tp = TextPainter(
        text: span,
        textDirection: TextDirection.ltr,
      );
      tp.layout();

      canvas.save();
      canvas.translate(x, y);

      canvas.rotate(
        isTop ? currentAngle + math.pi / 2 : currentAngle - math.pi / 2,
      );

      tp.paint(canvas, Offset(-tp.width / 2, -tp.height / 2));
      canvas.restore();

      if (isTop) {
        currentAngle += halfCharAngle;
      } else {
        currentAngle -= halfCharAngle;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CurvedTextPainter oldDelegate) {
    return oldDelegate.text != text ||
        oldDelegate.radius != radius ||
        oldDelegate.textStyle != textStyle ||
        oldDelegate.isTop != isTop;
  }
}
