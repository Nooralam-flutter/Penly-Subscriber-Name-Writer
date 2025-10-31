import 'package:flutter/material.dart';
import 'package:penly/Authentication/Signup_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:penly/Authentication/login_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: "Welcome to Penly",
      description: "Where every subscriber's name becomes beautiful art 🎨\nThank those who believed in you with creative designs 💫\nMake each name a masterpiece ✨️",
      icon: Icons.auto_awesome,
      color: Color(0xFF667EEA),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF667EEA),
          Color(0xFF764BA2),
        ],
      ),
      emoji: "🎨",
    ),
    OnboardingPage(
      title: "Create with Love",
      description: "Design heartfelt shoutouts for your superchat supporters 💫\nMake every fan feel appreciated ✨\nTurn their names into beautiful, creative highlights ❤️",
      icon: Icons.brush_outlined,
      color: Color(0xFF9C27B0),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF9C27B0),
          Color(0xFFE91E63),
        ],
      ),
      emoji: "✍️",
    ),
    OnboardingPage(
      title: "Share the Magic",
      description: "Share your name art with the world 🌍\nInspire others with your creativity 🚀\nReach millions of views, 100K+ subs & 10K+ watch hours ❤️",
      icon: Icons.share,
      color: Color(0xFFFF9800),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFF9800),
          Color(0xFFFF5722),
        ],
      ),
      emoji: "🌟",
    ),
  ];

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('hasCompletedOnboarding', true);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const SignupPage()),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: _pages[_currentPage].gradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Skip Button (hide on last page but keep space)
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: (_currentPage < _pages.length - 1)
                      ? TextButton(
                    onPressed: _completeOnboarding,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white.withOpacity(0.9),
                    ),
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                      : const SizedBox(
                    height: 45,
                  ),
                ),
              ),

              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _pages.length,
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemBuilder: (context, index) {
                    return _buildPage(_pages[index]);
                  },
                ),
              ),

              _buildBottomSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated Icon Container
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: page.color.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  page.icon,
                  size: 60,
                  color: Colors.white,
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Text(
                    page.emoji,
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 50),

          // Title with fade animation
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 300),
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: 0.5,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            child: Text(
              page.title,
            ),
          ),

          const SizedBox(height: 30),

          // Description with scrollable content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Text(
                page.description,
                style: TextStyle(
                  fontSize: 18,
                  height: 1.6,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Decorative Elements - Updated for each page
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: _getChipsForPage(_currentPage, page.color),
          ),
        ],
      ),
    );
  }
  // Add this method to your _OnboardingScreenState class
  List<Widget> _getChipsForPage(int pageIndex, Color color) {
    switch (pageIndex) {
      case 0: // Page 1
        return [
          _buildDecorativeElement("Artistic", color),
          _buildDecorativeElement("Personal", color),
          _buildDecorativeElement("Grateful", color),
        ];
      case 1: // Page 2
        return [
          _buildDecorativeElement("Creative", color),
          _buildDecorativeElement("Colorful", color),
          _buildDecorativeElement("Unique", color),
        ];
      case 2: // Page 3
        return [
          _buildDecorativeElement("Viral", color),
          _buildDecorativeElement("Engaging", color),
          _buildDecorativeElement("Popular", color),
        ];
      default:
        return [
          _buildDecorativeElement("Creative", color),
          _buildDecorativeElement("Beautiful", color),
          _buildDecorativeElement("Memorable", color),
        ];
    }
  }

  Widget _buildDecorativeElement(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white.withOpacity(0.8),
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.fromLTRB(40, 20, 40, 40),
      child: Column(
        children: [
          // Page Indicators
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_pages.length, (index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: _currentPage == index ? 28 : 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? Colors.white
                      : Colors.white.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: _currentPage == index
                      ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.5),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                      : null,
                ),
              );
            }),
          ),

          const SizedBox(height: 40),

          // Next/Get Started Button
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _pages[_currentPage].color,
                elevation: 8,
                shadowColor: Colors.black.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _currentPage < _pages.length - 1 ? "Continue" : "Get Started",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (_currentPage < _pages.length - 1) ...[
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 20),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Secondary indicator for last page
          if (_currentPage == _pages.length - 1)
            Text(
              "Start your creative journey",
              style: TextStyle(
                color: Colors.white.withOpacity(0.7),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final Gradient gradient;
  final String emoji;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.gradient,
    required this.emoji,
  });
}