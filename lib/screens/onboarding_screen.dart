import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const OnboardingScreen({super.key, required this.onComplete});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> slides = [
    {
      "icon": Icons.shield_outlined,
      "title": "Smart AI Filtering",
      "description":
          "Our advanced AI automatically detects and skips inappropriate scenes, vulgar language, and disturbing content in real-time.",
      "colors": [Color(0xFF3B82F6), Color(0xFF8B5CF6)]
    },
    {
      "icon": Icons.group_outlined,
      "title": "Family-Friendly Streaming",
      "description":
          "Choose from multiple safety levels - Family, Mild, or Strict - to create the perfect viewing experience for everyone.",
      "colors": [Color(0xFF8B5CF6), Color(0xFFEC4899)]
    },
    {
      "icon": Icons.auto_awesome,
      "title": "Personalized Experience",
      "description":
          "Get tailored content recommendations based on your preferences, cultural background, and safety settings.",
      "colors": [Color(0xFFEC4899), Color(0xFF7C3AED)]
    },
  ];

  void _nextPage() {
    if (_currentPage < slides.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onComplete();
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔝 Header Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _currentPage == 0 ? null : _prevPage,
                    icon: const Icon(Icons.chevron_left, size: 28),
                    color: _currentPage == 0 ? Colors.grey : Colors.white70,
                  ),
                  TextButton(
                    onPressed: widget.onComplete,
                    child: const Text(
                      "Skip",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),

            // 📱 PageView Slides
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: slides.length,
                itemBuilder: (context, index) {
                  final slide = slides[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // 🌟 Icon circle
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: slide["colors"],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: slide["colors"][1].withOpacity(0.4),
                                blurRadius: 20,
                                spreadRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            slide["icon"],
                            size: 60,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 30),

                        // 🧠 Title
                        Text(
                          slide["title"],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            foreground: Paint()
                              ..shader = const LinearGradient(
                                colors: [
                                  Color(0xFF6A5AE0),
                                  Color(0xFFE040FB)
                                ],
                              ).createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 📜 Description
                        Text(
                          slide["description"],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // 🔘 Dots Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                slides.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xFF6A5AE0)
                        : Colors.white30,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 👉 Next Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              child: ElevatedButton(
                onPressed: _nextPage,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),
                  backgroundColor: const Color(0xFF6A5AE0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  _currentPage == slides.length - 1 ? "Get Started" : "Next",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
      backgroundColor: const Color(0xFF1E1E2C),
    );
  }
}
