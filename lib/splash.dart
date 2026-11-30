 
import 'package:flutter/material.dart';
import 'package:spotify_clone/login.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),
    );
    _animation = Tween<double>(
      begin: 0.2,
      end: 1.0,
    ).animate(_animationController);
    _animationController.forward();
    nav();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _animationController.dispose();
  }

  Future<void> nav() async {
    await Future.delayed(Duration(seconds: 4));
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => Login(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff000000),
      body: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return ScaleTransition(scale: _animation, child: child);
        },
        child: Center(child: Image.asset("assets/images/spotifylogo.png")),
      ),
    );
  }
}
