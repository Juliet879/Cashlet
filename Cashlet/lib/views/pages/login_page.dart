import 'package:first_app/views/pages/hero_widget.dart';
import 'package:first_app/views/widget_tree.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.title});

  final String title;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController( );
  TextEditingController passwordController = TextEditingController( );
  String confirmedEmail = ' ';
  String confirmedPassword = ' ';


  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                HeroWidget(title: widget.title),
                SizedBox(height: 20),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onEditingComplete: () {
                    FocusScope.of(context).unfocus();
                  },
                ),
                SizedBox(height: 20),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onEditingComplete: () {
                    FocusScope.of(context).unfocus();
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    confirmLogin();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 128, 101, 133),
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 40.0),
                  ),
                  child: Text(widget.title),
                ),
                TextButton(
                  onPressed: () {
                    confirmLogin();
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 40.0),
                  ),
                  child: Text('Don\'t have an account? Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void confirmLogin() {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    // } else if (!emailController.text.contains('@')) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text('Please enter a valid email')),
    //   );
    //   return;
    // } else if (passwordController.text.length < 6) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text('Password must be at least 6 characters')),
    //   );
    //   return;
    } else if (confirmedEmail == emailController.text &&
        confirmedPassword == passwordController.text) {
      Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => WidgetTree()),
    );
      return;
    }
    setState(() {
      confirmedEmail = emailController.text;
      confirmedPassword = passwordController.text;
    });
  }
}
