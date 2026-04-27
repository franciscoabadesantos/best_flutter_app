import 'package:flutter/material.dart';

import '../../route_animations.dart';
import 'user_registration.dart';

class ThirdImformationPage extends StatelessWidget {
  const ThirdImformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            SizedBox(
              width: screenWidth * 0.8,
              height: screenHeight * 0.05,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .push(RouteAnimations().noSlide(const EmailSignInPage()));
                },
                child: const Text('Log in'),
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            SizedBox(
              width: screenWidth * 0.8,
              height: screenHeight * 0.05,
              child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context)
                        .push(RouteAnimations().noSlide(const SignUpPage()));
                  },
                  style: const ButtonStyle(),
                  child: const Text('Sign in')),
            ),
            SizedBox(height: screenHeight * 0.1),
          ],
        ),
      ),
    );
  }
}
