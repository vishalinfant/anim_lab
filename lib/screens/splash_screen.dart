import 'package:anim_lab/shared_widgets/info_fab.dart';
import 'package:anim_lab/shared_widgets/info_icon.dart';
import 'package:anim_lab/utils/routes/route_names.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../shared_widgets/info_bottom_sheet.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {

  late AnimationController _controller, _btnController;
  late Animation<double> _bounceAnimation, _btnScaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _btnController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.1,
    );
    _bounceAnimation =
        Tween<double>(begin: 0.0, end: -50.0).animate(CurvedAnimation(
          parent: _controller,
          curve: Curves.easeInOut,
        ));
    _btnScaleAnimation =
        Tween<double>(begin: 1.0, end: 0.7).animate(CurvedAnimation(
          parent: _btnController,
          curve: Curves.easeOut,
        ));
  }

  @override
  void dispose() {
    _controller.dispose();
    _btnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (_, child) {
              return Transform.translate(
                offset: Offset(0, _bounceAnimation.value),
                child: child,
              );
            },
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.animation, size: 100, color: Colors.blue),
                  const SizedBox(height: 16),
                  Text(
                    "AnimLab",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w600,
                      color: Colors.blueGrey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                spacing: 10,
                children: [
                  GestureDetector(
                    onTap: _onGetStartedTap,
                    child: ScaleTransition(
                      scale: _btnScaleAnimation,
                      child: Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(50),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blueAccent.withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: const Text(
                          "Get Started",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ),
                  InfoIcon(
                      onPressed: (){
                        _showInfo(
                            title: "Button Tap Scale Animation",
                            description: "This screen uses a smooth scale-down animation when the button is tapped. "
                            "The button momentarily shrinks to 95% of its size, creating a subtle micro-interaction "
                            "that makes the UI feel more responsive and alive."
                        );
                      }
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
      floatingActionButton: InfoFab(
        label: "Logo Animation Info",
          title: "Bounce Animation - Logo",
          description: "This splash screen uses a bounce effect created with an AnimationController "
              "and a Tween that moves the widget up and down. The animation repeats in a "
              "smooth curve (easeInOut), making the text or icon appear like it's gently "
              "bouncing. This effect draws attention and gives the splash screen a playful, "
              "energetic feel.",
        onPressed: (String title, String description){
            _showInfo(title: title, description: description);
        },
      ),
    );
  }

  void _showInfo({required String title, required String description}) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return InfoBottomSheet(
          title: title,
          message: description,
        );
      },
    );
  }

  void _onGetStartedTap() async {
    // Button press animation
    await _btnController.forward();
    await _btnController.reverse();

    // Show Bottom Sheet
    // ignore: use_build_context_synchronously
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to AnimLab 🎨",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 14),
              const Text(
                "Explore smooth, playful, and creative Flutter animations. "
                    "More animations await you throughout the app—enjoy exploring! "
                "This screen uses a smooth scale-down animation when the button is tapped.\n"
                  "Tap the info ( i ) icon to learn how every animation works.",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    context.go(RouteNames.dashboard);
                  },
                  child: const Text(
                    "Continue",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

}