import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _lineController;
  late AnimationController _textController;
  late AnimationController _taglineController;
  late AnimationController _particleController;
  late AnimationController _exitController;

  late Animation<double> _lineWidth;
  late Animation<double> _nameFade;
  late Animation<double> _nameLetterSpacing;
  late Animation<double> _taglineFade;
  late Animation<Offset> _taglineSlide;
  late Animation<double> _exitFade;

  @override
  void initState() {
    super.initState();

    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _taglineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _exitController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _lineWidth = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _lineController, curve: Curves.easeOutCubic),
    );

    _nameFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOut),
    );

    _nameLetterSpacing = Tween<double>(begin: 20, end: 4).animate(
      CurvedAnimation(parent: _textController, curve: Curves.easeOutCubic),
    );

    _taglineFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _taglineController, curve: Curves.easeIn),
    );

    _taglineSlide = Tween<Offset>(
      begin: const Offset(0, 0.8),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _taglineController, curve: Curves.easeOutCubic),
    );

    _exitFade = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeIn),
    );

    // Sequence
    Future.delayed(const Duration(milliseconds: 300), () {
      _lineController.forward().then((_) {
        _textController.forward().then((_) {
          Future.delayed(const Duration(milliseconds: 200), () {
            _taglineController.forward();
          });
        });
      });
    });

    Future.delayed(const Duration(milliseconds: 3200), () {
      if (mounted) {
        _exitController.forward().then((_) {
          if (mounted) {
            Navigator.pushReplacementNamed(context, '/schools');
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _lineController.dispose();
    _textController.dispose();
    _taglineController.dispose();
    _particleController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF06060F),
      body: FadeTransition(
        opacity: _exitFade,
        child: Stack(
          children: [
            // Particles
            AnimatedBuilder(
              animation: _particleController,
              builder: (context, child) {
                return CustomPaint(
                  painter: ParticlePainter(_particleController.value),
                  size: Size.infinite,
                );
              },
            ),

            // Subtle gradient orb
            Center(
              child: AnimatedBuilder(
                animation: _textController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _nameFade.value * 0.4,
                    child: Container(
                      width: 400,
                      height: 200,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFF6C63FF).withOpacity(0.25),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated line before text
                  AnimatedBuilder(
                    animation: _lineWidth,
                    builder: (context, child) {
                      return Container(
                        width: 200 * _lineWidth.value,
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xFF6C63FF),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // CAMPUZE text with letter spacing animation
                  AnimatedBuilder(
                    animation: _textController,
                    builder: (context, child) {
                      return Opacity(
                        opacity: _nameFade.value,
                        child: ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFFFFFFF),
                              Color(0xFFB8B5FF),
                              Color(0xFF6C63FF),
                            ],
                          ).createShader(bounds),
                          child: Text(
                            'CAMPUZE',
                            style: GoogleFonts.poppins(
                              fontSize: 42,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: _nameLetterSpacing.value,
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 16),

                  // Animated line after text
                  AnimatedBuilder(
                    animation: _lineWidth,
                    builder: (context, child) {
                      return Container(
                        width: 200 * _lineWidth.value,
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xFF6C63FF),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Tagline
                  SlideTransition(
                    position: _taglineSlide,
                    child: FadeTransition(
                      opacity: _taglineFade,
                      child: Text(
                        'YOUR SCHOOL. YOUR WAY.',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.35),
                          letterSpacing: 4.0,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Bottom progress
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: _taglineFade,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 100),
                  child: AnimatedBuilder(
                    animation: _particleController,
                    builder: (context, child) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: _particleController.value / 6 * 4,
                          backgroundColor: Colors.white.withOpacity(0.05),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF6C63FF),
                          ),
                          minHeight: 1.5,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ParticlePainter extends CustomPainter {
  final double progress;

  ParticlePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final particles = List.generate(50, (i) => i);
    for (var i in particles) {
      final paint = Paint()
        ..color = const Color(0xFF6C63FF)
            .withOpacity(((i % 4) * 0.05 + 0.03))
        ..style = PaintingStyle.fill;

      final x = (i * 0.618033988749895 * size.width) % size.width;
      final y = (size.height -
              (progress * size.height * (0.2 + (i % 5) * 0.12) +
                      (i * 0.381966011250105 * size.height)) %
                  size.height);
      final radius = 1.0 + (i % 3) * 0.7;

      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}