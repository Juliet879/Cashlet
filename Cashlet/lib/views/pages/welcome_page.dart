import 'package:first_app/views/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Lottie.asset('assets/lotties/Money.json'),
              ),
              SizedBox(height: 30),
              FittedBox(
                child: Text(
                  'Cashlet',
                  style: TextStyle(
                    color: const Color.fromARGB(219, 128, 101, 133),
                    fontSize: 40,
                    letterSpacing: 30,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ),
              SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPage(title: 'Register'),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 128, 101, 133),
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 40.0),
                ),
                child: Text('Get Started'),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginPage(title: 'Login'),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 40.0),
                ),
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
