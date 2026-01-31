import 'package:flutter/material.dart';
import 'package:flutter_application_1/OnboardingScreen.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Color(0xFFFAEFC9),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.elliptical(200, 200),
                    bottomRight: Radius.elliptical(200, 200),
                  ),
                ),
              ),
              Positioned(
                bottom: -100,
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    'images/pic1.png',
                    height: 400,
                    width: 350,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 130),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Unplug your life',
              style: TextStyle(
                fontFamily: 'GrandHotel',
                fontSize: 42,
                color: Color(0xFF9B3C82),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Set up different measures to start with your life',

              style: TextStyle(fontSize: 22),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 80),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF9B3C82),
              foregroundColor: Color.fromARGB(255, 255, 255, 255),
              fixedSize: Size(320, 50),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OnboardingScreen()),
              );
            },
            child: Text('Get Started'),
          ),
        ],
      ),
    );
  }
}
