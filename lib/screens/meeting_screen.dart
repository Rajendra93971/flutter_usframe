import 'dart:async';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter/services.dart';

class MeetingScreen extends StatefulWidget {
  const MeetingScreen({super.key});

  @override
  State<MeetingScreen> createState() => _MeetingScreenState();
}

class _MeetingScreenState extends State<MeetingScreen> {
  static const Color primaryColor = Color(0xFF146CFF);
  static const Color dangerColor = Color(0xFFFF1B1B);
  static const Color lightCard = Color(0xFFF1F2FF);

  final String meetingLink = "https://www.usframe.com/";

  bool showSettings = false;
  bool micOn = true;
  bool videoOn = true;
  bool speakerOn = false;

  bool selfView = false;
  bool debugMode = false;
  bool expandVideo = false;
  bool nightMode = false;

  Duration callDuration = Duration.zero;
  Timer? timer;

  double appVolume = 50;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        callDuration += const Duration(seconds: 1);
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }

  void _openQR() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: QrImageView(data: meetingLink, size: 200),
        ),
      ),
    );
  }

  void _openEmojiSheet() {
    showModalBottomSheet(
      context: context,
      builder: (_) => GridView.count(
        crossAxisCount: 5,
        padding: const EdgeInsets.all(20),
        children: const [
          Text("😀", style: TextStyle(fontSize: 28)),
          Text("👏", style: TextStyle(fontSize: 28)),
          Text("🔥", style: TextStyle(fontSize: 28)),
          Text("🎉", style: TextStyle(fontSize: 28)),
          Text("❤️", style: TextStyle(fontSize: 28)),
        ],
      ),
    );
  }

  void _openSpeakerControl() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("App Volume", style: TextStyle(fontSize: 18)),
            Slider(
              value: appVolume,
              min: 0,
              max: 100,
              onChanged: (v) {
                setState(() => appVolume = v);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: Stack(
        children: [
          /// MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  /// HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      /// LOGO + TEXT (VERTICAL)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset('assets/logo.png', width: 32),
                          const SizedBox(height: 5),
                          const Text(
                            "UsFrame!",
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),

                      /// SETTINGS ICON
                      GestureDetector(
                        onTap: () => setState(() => showSettings = true),
                        child: CircleAvatar(
                          backgroundColor: const Color.fromARGB(
                            255,
                            200,
                            200,
                            203,
                          ),
                          child: Image.asset('assets/setting.png', width: 32),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // /// HEADER
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Row(
                  //       children: [
                  //         Image.asset('assets/logo.png', width: 32),
                  //         const SizedBox(width: 8),
                  //         const Text(
                  //           "\nUsFrame!",
                  //           style: TextStyle(
                  //             color: primaryColor,
                  //             fontSize: 24,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         )
                  //       ],
                  //     ),
                  //     GestureDetector(
                  //       onTap: () => setState(() => showSettings = true),
                  //       child: CircleAvatar(
                  //         backgroundColor: lightCard,
                  //         child: Image.asset('assets/setting.png', width: 32),
                  //       ),
                  //     )
                  //   ],
                  // ),

                  /// LINK + QR ROW
                  Row(
                    children: [
                      /// LINK BOX
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade400),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  meetingLink,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 16,
                                    // height: 1.4,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),

                              /// COPY ICON
                              IconButton(
                                icon: Image.asset('assets/copy.png', width: 24),
                                onPressed: () {
                                  Clipboard.setData(
                                    ClipboardData(text: meetingLink),
                                  );

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Link copied"),
                                      duration: Duration(seconds: 1),
                                    ),
                                  );
                                },
                              ),

                              // /// COPY ICON
                              // IconButton(
                              //   icon: Image.asset('assets/copy.png', width: 22),
                              //   onPressed: () {
                              //     Clipboard.setData(
                              //       ClipboardData(text: meetingLink),
                              //     );
                              //     ScaffoldMessenger.of(context).showSnackBar(
                              //       const SnackBar(
                              //         content: Text("Link copied"),
                              //       ),
                              //     );
                              //   },
                              // ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      /// QR OUTSIDE BOX
                      GestureDetector(
                        onTap: _openQR,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Image.asset('assets/qr.png', width: 28),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // /// LINK BOX
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 12),
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(12),
                  //     border: Border.all(color: Colors.grey.shade400),
                  //   ),
                  //   child: Row(
                  //     children: [
                  //       Expanded(child: Text(meetingLink)),
                  //       IconButton(
                  //         icon: Image.asset('assets/copy.png', width: 22),
                  //         onPressed: () {},
                  //       ),
                  //       GestureDetector(
                  //         onTap: _openQR,
                  //         child: Container(
                  //           padding: const EdgeInsets.all(6),
                  //           decoration: BoxDecoration(
                  //             color: primaryColor,
                  //             borderRadius: BorderRadius.circular(8),
                  //           ),
                  //           child: Image.asset('assets/qr.png', width: 22),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),

                  // const SizedBox(height: 28),

                  /// VIDEO AREA
                  Expanded(
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            'assets/client.png',
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        /// TIMER
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Image.asset('assets/timer.png', width: 18),
                                const SizedBox(width: 10),
                                Text(_formatDuration(callDuration)),
                              ],
                            ),
                          ),
                        ),

                        /// SELF VIEW
                        Positioned(
                          bottom: 42,
                          right: 10,

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/self.png',
                              width: 165,
                              height: 155,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        /// EMOJI BUTTON
                        Positioned(
                          bottom: 12,
                          right: 0,
                          child: GestureDetector(
                            onTap: _openEmojiSheet,
                            child: CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Image.asset('assets/emoji.png', width: 24),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// FOOTER CONTROLS
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: lightCard,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        /// Labels Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Padding(
                              padding: EdgeInsets.only(left: 20),
                              child: Text("Local"),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 150),
                              child: Text("Remote"),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        /// Controls Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            /// LOCAL
                            Row(
                              children: [
                                _mediaButton('assets/mic.png', micOn, () {
                                  setState(() => micOn = !micOn);
                                }),
                                const SizedBox(width: 10),
                                _mediaButton('assets/video.png', videoOn, () {
                                  setState(() => videoOn = !videoOn);
                                }),
                              ],
                            ),

                            /// REMOTE
                            Row(
                              children: [
                                _mediaButton('assets/mic.png', micOn, () {}),
                                const SizedBox(width: 10),
                                _mediaButton(
                                  'assets/video.png',
                                  videoOn,
                                  () {},
                                ),
                              ],
                            ),

                            /// SPEAKER
                            _speakerButton(),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// Leave Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: dangerColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/home');
                            },
                            child: const Text("Leave Room",
                             style: TextStyle(
                             
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),),
                            
                          ),
                        ),
                      ],
                    ),
                  ),

                  //                   /// FOOTER CONTROLS
                  //                   Container(
                  //                     padding: const EdgeInsets.all(10),
                  //                     decoration: BoxDecoration(
                  //                       color: lightCard,
                  //                       borderRadius: BorderRadius.circular(16),
                  //                     ),
                  //                     child: Column(
                  //                       children: [

                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: const [
                  //     Text("Local"),
                  //     SizedBox(width: 20), // control gap here
                  //     Text("Remote"),
                  //   ],
                  // ),

                  //                         // Row(
                  //                         //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                         //   children: const [
                  //                         //     Text("Local"),
                  //                         //     Text("Remote"),
                  //                         //   ],
                  //                         // ),

                  //                         const SizedBox(height: 12),

                  //                         Row(
                  //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //                           children: [
                  //                             _mediaButton('assets/mic.png', micOn, () {
                  //                               setState(() => micOn = !micOn);
                  //                             }),
                  //                             _mediaButton('assets/video.png', videoOn, () {
                  //                               setState(() => videoOn = !videoOn);
                  //                             }),
                  //                             _speakerButton(),
                  //                           ],
                  //                         ),

                  //                         const SizedBox(height: 6),

                  //                         SizedBox(
                  //                           width: double.infinity,
                  //                           child: ElevatedButton(
                  //                             style: ElevatedButton.styleFrom(
                  //                               backgroundColor: dangerColor,
                  //                               shape: RoundedRectangleBorder(
                  //                                   borderRadius: BorderRadius.circular(12)),
                  //                             ),
                  //                             onPressed: () {
                  //                               Navigator.pushReplacementNamed(context, '/home');
                  //                             },
                  //                             child: const Text("Leave Room"),
                  //                           ),
                  //                         )
                  //                       ],
                  //                     ),
                  //                   )
                ],
              ),
            ),
          ),

          /// SETTINGS OVERLAY
          if (showSettings)
            _SettingsOverlay(
              onClose: () => setState(() => showSettings = false),
              selfView: selfView,
              debugMode: debugMode,
              expandVideo: expandVideo,
              nightMode: nightMode,
              onToggle: (key, value) {
                setState(() {
                  if (key == "self") selfView = value;
                  if (key == "debug") debugMode = value;
                  if (key == "expand") expandVideo = value;
                  if (key == "night") nightMode = value;
                });
              },
            ),
        ],
      ),
    );
  }

  Widget _mediaButton(String asset, bool isOn, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isOn ? primaryColor : dangerColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset(asset, width: 20, color: Colors.white),
      ),
    );
  }

  Widget _speakerButton() {
    return GestureDetector(
      onTap: _openSpeakerControl,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFE2E4FD),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset('assets/speaker.png', width: 20),
      ),
    );
  }
}

class _SettingsOverlay extends StatelessWidget {
  final VoidCallback onClose;
  final bool selfView;
  final bool debugMode;
  final bool expandVideo;
  final bool nightMode;
  final Function(String, bool) onToggle;

  const _SettingsOverlay({
    required this.onClose,
    required this.selfView,
    required this.debugMode,
    required this.expandVideo,
    required this.nightMode,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white.withOpacity(.97),
      padding: const EdgeInsets.all(20),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Settings", style: TextStyle(fontSize: 22)),
                IconButton(icon: const Icon(Icons.close), onPressed: onClose),
              ],
            ),
            _toggleTile("Self View", selfView, (v) => onToggle("self", v)),
            _toggleTile("Debug Mode", debugMode, (v) => onToggle("debug", v)),
            _toggleTile(
              "Expand Video",
              expandVideo,
              (v) => onToggle("expand", v),
            ),
            _toggleTile("Night Mode", nightMode, (v) => onToggle("night", v)),
          ],
        ),
      ),
    );
  }

  Widget _toggleTile(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      activeColor: Colors.green,
      onChanged: onChanged,
    );
  }
}
