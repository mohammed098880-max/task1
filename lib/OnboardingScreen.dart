import 'package:flutter/material.dart';
import 'package:flutter_application_1/second_screen.dart';
import 'package:flutter_application_1/ThirdScreen.dart';
import 'package:flutter_application_1/buildBottomBar.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  PageController? _controller;

  @override


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: const [SecondScreen(), Thirdscreen()],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: TextButton(onPressed: () => {}, child: Text('SKIP',style: TextStyle(color: Colors.black),)),
              ),
              BuildBottomBar(currentPage: currentPage),
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: TextButton(
                  onPressed: () => {},
                  child: Text('NEXT',style: TextStyle(color: Colors.black),),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
