import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/splash_screens/splash2.dart';

class Splash1 extends StatefulWidget {
  static const screenRoute = '/splash_screen_1';
  const Splash1({super.key});

  @override
  State<Splash1> createState() => _Splash1State();
}

class _Splash1State extends State<Splash1> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _bgController;
  late AnimationController _textController;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _textController.forward();

    Future.delayed(const Duration(seconds: 4), () {
      Navigator.of(context).pushReplacementNamed(Splash2.screenRoute);
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _bgController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: AnimatedBuilder(
        animation: _bgController,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color.fromARGB(255, 73, 25, 11),
                  const Color.fromARGB(255, 78, 53, 19),
                  const Color.fromARGB(255, 44, 41, 10),
                  const Color.fromARGB(255, 94, 94, 94),
                ],
                stops: [
                  0.0,
                  0.5 + 0.5 * math.sin(_bgController.value * 2 * math.pi),
                  0.8,
                  1.0,
                ],
              ),
            ),
            child: Stack(
              children: [
                // دوائر متحركة بالخلفية
                ...List.generate(5, (i) {
                  final angle = _bgController.value * 2 * math.pi + i;
                  final radius = 60.0 + 30.0 * math.sin(angle);
                  return Positioned(
                    left: size.width / 2 + math.cos(angle) * 120 - radius / 2,
                    top: size.height / 2 + math.sin(angle) * 120 - radius / 2,
                    child: Container(
                      width: radius,
                      height: radius,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.08 * (i + 1)),
                      ),
                    ),
                  );
                }),
                // اللوجو المتحرك
                Center(
                  child: AnimatedBuilder(
                    animation: _logoController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _logoController.value * 2 * math.pi,
                        child: Transform.scale(
                          scale: 1.0 +
                              0.2 *
                                  math.sin(_logoController.value * 2 * math.pi),
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.orange.withOpacity(0.4),
                                  blurRadius: 30,
                                  spreadRadius: 10,
                                ),
                              ],
                              image: const DecorationImage(
                                image: AssetImage('images/logo_1.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // نص متحرك Fade
                Positioned(
                  bottom: size.height * 0.18,
                  left: 0,
                  right: 0,
                  child: FadeTransition(
                    opacity: _textController,
                    child: Column(
                      children: [
                        Text(
                          'Restaurant App',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange.shade900,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Eat. Enjoy. Repeat.',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.orange.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// تم حذف الكلاس المكرر
