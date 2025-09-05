import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_page.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_animationController);

    _animationController.forward();

    // Navigate to home after 3 seconds
    Future.delayed(Duration(seconds: 3), () {
      Get.offAll(() => HomePage());
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/newsera-logo.png',
                width: 350,
              ),
              SizedBox(height: 20),
              Text(
                'Bukan Cuma Update, Tapi Up-to-Date.',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: const Color(0xFF175270)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
