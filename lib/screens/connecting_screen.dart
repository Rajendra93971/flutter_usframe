import 'package:flutter/material.dart';

class ConnectingScreen extends StatefulWidget {
  const ConnectingScreen({super.key});

  @override
  State<ConnectingScreen> createState() => _ConnectingScreenState();
}

class _ConnectingScreenState extends State<ConnectingScreen>
    with SingleTickerProviderStateMixin {

  late final AnimationController _rotationController;

  int _currentStep = 0;

  final List<_ConnectionStep> _steps = const [
    _ConnectionStep(
      title: "Connect to server",
      subtitle: "Connected to server",
    ),
    _ConnectionStep(
      title: "Prepare your room",
      subtitle: "Room ready",
    ),
    _ConnectionStep(
      title: "Access camera & microphone",
      subtitle: "Unable to access camera (Requested device not found)",
    ),
    _ConnectionStep(
      title: "Join the room",
      subtitle: "Camera was unavailable. Join aborted.",
    ),
  ];

  @override
  void initState() {
    super.initState();

    // Infinite rotation
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _simulateSteps();
  }

  Future<void> _simulateSteps() async {
  for (int i = 0; i < _steps.length; i++) {
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    setState(() {
      _currentStep = i;
    });
  }

  // Wait a little after last step turns green
  await Future.delayed(const Duration(milliseconds: 600));
  if (!mounted) return;

  Navigator.pushReplacementNamed(context, '/meeting');
}


  // Future<void> _simulateSteps() async {
  //   for (int i = 0; i < _steps.length; i++) {
  //     await Future.delayed(const Duration(seconds: 1));
  //     if (!mounted) return;

  //     setState(() {
  //       _currentStep = i;
  //     });
  //   }
  // }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  static const Color primaryColor = Color(0xFF146CFF);
  static const Color cardColor = Color(0xFFF1F2FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Logo
              Image.asset(
                'assets/logo.png',
                width: 32,
                height: 32,
              ),

              const SizedBox(height: 8),

              /// UsFrame Text
              const Text(
                "UsFrame!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),

              const SizedBox(height: 20),

              /// Connecting Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [

                    /// Rotating Image
                    RotationTransition(
                      turns: _rotationController,
                      child: Image.asset(
                        'assets/connecting.png',
                        width: 70,
                        height: 70,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Connecting",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      "Joining the room",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// Status Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: List.generate(
                    _steps.length,
                    (index) => _StatusItem(
                      step: _steps[index],
                      isActive: index <= _currentStep,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Data Model
class _ConnectionStep {
  final String title;
  final String subtitle;

  const _ConnectionStep({
    required this.title,
    required this.subtitle,
  });
}

/// Status Row Widget
class _StatusItem extends StatelessWidget {
  final _ConnectionStep step;
  final bool isActive;

  const _StatusItem({
    required this.step,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Dot
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: isActive ? Colors.red : Colors.grey.shade400,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 14),

          /// Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: isActive ? Colors.black : Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: isActive ? Colors.black87 : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
