// ignore_for_file: library_private_types_in_public_api
import 'package:flutter/material.dart';
import 'package:sonny/models/venues_db.dart';
import 'fade_screen.dart'; // Import the custom fade transition
import 'home_screen.dart'; // Import the home screen

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key, required this.stores});
  final VenuesDB stores;

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller; // Controller to manage the animation
  late Animation<double> _animation; // Animation to handle the fade effect

  @override
  void initState() {
    super.initState();
    // Initialize the animation controller with a duration of 2 seconds
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    // Define a curved animation
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    // Start the animation
    _controller.forward();

    // After 5 seconds, navigate to the home screen with a fade transition
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacement(FadeRoute(page: HomeScreen(stores: widget.stores)));
    });
  }

  @override
  void dispose() {
    // Dispose the animation controller to free up resources
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9A5AA),
      body: FadeTransition(
        opacity: _animation,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'SONNY TRADE',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 5),
              Image.asset(
                'assets/images/sonny_logo.png',
                width: 100,
                height: 50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
