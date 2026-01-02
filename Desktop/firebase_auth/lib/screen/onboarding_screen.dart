import 'package:firebase_auth/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<Widget> _page = [
    IntroScreen(
      title: 'Welcome To Our Restaurant',
      description:
          'We delivery the best meal for customer and we make sure it get a better service from us',
      imagPath: 'lib/assets/img_1.png',
      backgroundColor: Colors.white,
    ),
    IntroScreen(
      title: 'Delivery is swift',
      description:
          'We delivery the best meal for customer and we make sure it get a better service from us',
      imagPath: 'lib/assets/img_2.png',
      backgroundColor: Colors.red,
    ),
    IntroScreen(
      title: 'Customer comes first',
      description:
          'We delivery the best meal for customer and we make sure it get a better service from us',
      imagPath: 'lib/assets/img_3.png',
      backgroundColor: Colors.orangeAccent,
    ),
    IntroScreen(
      title: 'Meal are warm',
      description:
          'We delivery the best meal for customer and we make sure it get a better service from us',
      imagPath: 'lib/assets/img_4.png',
      backgroundColor: Colors.lightGreen,
    ),
    IntroScreen(
      title: 'Successful',
      description:
          'We delivery the best meal for customer and we make sure it get a better service from us',
      imagPath: 'lib/assets/img_5.png',
      backgroundColor: Colors.blue,
    ),
  ];

  void _skip() {
    _pageController.animateToPage(
      _page.length - 1,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _onNext() {
    if (_currentIndex < _page.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      _onFinished();
    }
  }

  void _onFinished() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => {
              setState(() {
                _currentIndex = index;
              }),
            },
            itemCount: _page.length,
            itemBuilder: (context, index) => _page[index],
          ),
          _currentIndex == _page.length - 1
              ? SizedBox.shrink()
              : Positioned(
                  bottom: 50,
                  left: 30,
                  child: TextButton(
                    onPressed: _skip,
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
          Positioned(
            bottom: 50,
            right: 30,
            child: TextButton(
              onPressed: _onNext,
              child: Text(
                _currentIndex == _page.length - 1 ? 'Finish' : 'Next',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 58,
            child: Center(
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _page.length,
                effect: WormEffect(
                  dotColor: Colors.grey,
                  dotWidth: 10,
                  dotHeight: 10,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class IntroScreen extends StatelessWidget {
  final String title;
  final String description;
  final String imagPath;
  final Color backgroundColor;
  const IntroScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imagPath,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: backgroundColor),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagPath, height: 380),
          SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
