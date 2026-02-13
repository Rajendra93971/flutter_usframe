import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryColor = Color(0xFF146CFF);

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

              /// Top Left Logo
              Image.asset(
                'assets/logo.png',
                width: 32,
                height: 32,
              ),

              const SizedBox(height: 16),

              /// Welcome Text
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "Hi Welcome to ",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text: "UsFrame!",
                      style: TextStyle(color: Color(0xFF146CFF)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Main Video Preview Card
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      /// Stack for images
                      Stack(
                        children: [

                          /// Client Image
                          ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.asset(
                              'assets/client.png',
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          /// Timer Box (Top Left)
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    'assets/timer.png',
                                    width: 18,
                                    height: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    "00:03:27",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          /// Self Video (Bottom Right)
                          Positioned(
                            bottom: 16,
                            right: 16,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                'assets/self.png',
                                width: 130,
                                height: 120,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // /// Try UsFrame Title
                      // const Text(
                      //   "Try ",
                      //   style: TextStyle(
                      //     fontSize: 16,
                      //     fontWeight: FontWeight.w600,
                      //   ),
                      // ),

                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 15,
                            // margin: EdgeInsets.only(bottom: 4),
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(text: "Try "),
                            TextSpan(
                              text: "UsFrame",
                              style: TextStyle(
                                color: Color(0xFF146CFF),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        "for fast, hassle-free one-on-one video calls! No installs, just a simple interface and full controls. Perfect for interviews, mentoring, or casual chats. Share the link and start chatting instantly from your browser!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/connecting');
                  },
                  child: const Text(
                    "Start Video Session",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
