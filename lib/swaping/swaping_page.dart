import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:sizer/sizer.dart';
import '../login/login_page.dart';

class SwapingPage extends StatefulWidget {
  const SwapingPage({super.key});

  @override
  State<SwapingPage> createState() => _SwapingPageState();
}

class _SwapingPageState extends State<SwapingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        pages: [
          PageViewModel(
            title: '',
            bodyWidget: SizedBox(
              height: 100.h * 0.7,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/fashionshop.png"),
                  Text(
                    'Choose Products',
                    style: TextStyle(fontSize: 30.px, color: Colors.black),
                  ),
                  Text(
                    'Amet minim mollit non deserunt ullamco est  \n sit aliqua dolor do amet sint. Velit officia \n consequat duis enim velit mollit.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          PageViewModel(
            title: '',
            bodyWidget: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.7,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Image.asset('assets/Salesconsulting.png'),
                  Text(
                    'Make Payment',
                    style: TextStyle(color: Colors.black, fontSize: 30),
                  ),
                  Text(
                    'Amet minim mollit non deserunt ullamco est \n sit aliqua dolor do amet sint. Velit officia \n consequat duis enim velit mollit.',
                    style: TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          PageViewModel(
            title: '',
            bodyWidget: SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.7,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/Shoppingbag.png'),
                  Text(
                    'Get Your Order',
                    style: TextStyle(fontSize: 30, color: Colors.black),
                  ),
                  Text(
                    'Amet minim mollit non deserunt ullamco est \n sit aliqua dolor do amet sint. Velit officia \n consequat duis enim velit mollit.',
                    style: TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
        showSkipButton: true,
        skip: const Text("Skip"),
        next: const Text("Next"),
        done: const Text("Done", style: TextStyle(fontWeight: FontWeight.w700)),
        onDone: () {
          _navigateToPage(context);
        },
        onSkip: () {
          _navigateToPage(context);
        },
        dotsDecorator: DotsDecorator(
          size: const Size.square(10.0),
          activeSize: const Size(20.0, 10.0),
          activeColor: Theme.of(context).colorScheme.secondary,
          color: Colors.black26,
          spacing: const EdgeInsets.symmetric(horizontal: 3.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
      ),
    );
  }

  _navigateToPage(context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }
}
