import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TributeWallScreen extends StatefulWidget {
  const TributeWallScreen({super.key});

  @override
  State<TributeWallScreen> createState() => _TributeWallScreenState();
}

class _TributeWallScreenState extends State<TributeWallScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final FlutterTts flutterTts = FlutterTts();

  final List<Map<String, dynamic>> viewerNames = [
    {"name": "Noor Alam", "type": "subs"},
    {"name": "App Developer", "type": "normal"},
    {"name": "My Youtube", "type": "subs"},
    {"name": "@Live Noor Ji", "type": "normal"},
  ];


  String? currentHonoredName;
  bool isAnimating = false;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  Future<void> speak(String message) async {
    await flutterTts.setLanguage("en-IN");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.setVolume(1.5);
    await flutterTts.speak(message);

  }

  Future<void> addName(String name, {bool isSubs = false}) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty || isAnimating) return;

    setState(() {
      currentHonoredName = trimmed;
      isAnimating = true;
    });

    _controller.clear();
    _focusNode.requestFocus();

    await speak("THANK YOU $trimmed");

    _confettiController.play();

    await Future.delayed(const Duration(milliseconds: 2000));

    setState(() {
      viewerNames.insert(0, {
        "name": trimmed,
        "type": isSubs ? "subs" : "normal",
      });
      currentHonoredName = null;
      isAnimating = false;
    });
  }

  Widget buildModernCard(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6A00), Color(0xFFFF8E53)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(2, 4),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.emoji_events_outlined, color: Colors.white, size: 20),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white,),
          ),
          const SizedBox(width: 6),
          //  const Icon(Icons.emoji_events_outlined, color: Colors.yellowAccent, size: 18),
        ],
      ),
    );
  }

  Widget buildNormalCard(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 4,
            offset: const Offset(2, 2),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, color: Colors.redAccent, size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.thumb_up, color: Colors.blueAccent, size: 16),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _confettiController.dispose();
    flutterTts.stop();
    // 🔻 wapas system UI show karne ke liye
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding:
              const EdgeInsets.symmetric(horizontal: 16,),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "🌟 Join the SUBSCRIBER's wall 🌟",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: isMobile ? 22 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  // Input + Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // TextField
                      Flexible(
                        child: SizedBox(
                          height: 70, // fixed height for TextField
                          child: TextField(
                            controller: _controller,
                            focusNode: _focusNode,
                            style: const TextStyle(color: Colors.black),
                            onSubmitted: (v) => addName(v),
                            decoration: InputDecoration(
                              hintText: "Your name here...",
                              hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(color: Colors.grey, width: 1.2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 5),

                      // Buttons Column
                      SizedBox(
                        height: 70, // match TextField height
                        child: Column(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => addName(_controller.text),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                ),
                                child: const FittedBox(
                                  child: Text(
                                    "Next Name",
                                    style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold,),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => addName(_controller.text, isSubs: true),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                ),
                                child: const FittedBox(
                                  child: Text(
                                    "SuperChats",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),


                  if (currentHonoredName != null)
                    AnimatedTextKit(
                      animatedTexts: [
                        TypewriterAnimatedText(
                          "Thank you, $currentHonoredName 🙏💖",
                          textStyle: TextStyle(
                            color: Colors.deepOrange,
                            fontSize: isMobile ? 20 : 28, // mobile vs tablet
                            fontWeight: FontWeight.bold,
                          ),
                          speed: const Duration(milliseconds: 60), // natural typewriter speed
                        ),
                      ],
                      totalRepeatCount: 1,
                      pause: const Duration(milliseconds: 500),
                      displayFullTextOnTap: true, // if user taps, show full immediately
                    ),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "🙌 Your Name on Wall:",
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: viewerNames.map((data) {
                      final name = data["name"] as String;
                      final type = data["type"] as String;
                      return type == "subs"
                          ? buildModernCard("$name 👑")
                          : buildNormalCard("$name");
                    }).toList(),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),

            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                numberOfParticles: 20,
                gravity: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

