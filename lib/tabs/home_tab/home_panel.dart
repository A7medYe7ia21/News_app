import 'package:flutter/material.dart';
import 'package:tryiak/app_theme.dart';

class HomePanel extends StatefulWidget {
  const HomePanel({super.key});

  @override
  State<HomePanel> createState() => _HomePanelState();
}

class _HomePanelState extends State<HomePanel> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<String> images = [
    "assets/delivery.png",
    "assets/delivery.png",
    "assets/delivery.png",
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final imageHeight = screenHeight * 0.25;
    final dotSize = screenWidth * 0.02;
    final dotActiveSize = screenWidth * 0.025;
    final spacing = screenHeight * 0.01;

    return Column(
      children: [
        Container(
          height: imageHeight,
          width: screenWidth,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(screenWidth * 0.04),
            child: PageView.builder(
              controller: _pageController,
              itemCount: images.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                );
              },
            ),
          ),
        ),

        SizedBox(height: spacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            images.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
              width: currentIndex == index ? dotActiveSize : dotSize,
              height: currentIndex == index ? dotActiveSize : dotSize,
              decoration: BoxDecoration(
                color: currentIndex == index
                    ? AppTheme.primaryColor
                    : AppTheme.gray2,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
