import 'package:first_app/data/constants.dart';
import 'package:first_app/data/notifiers.dart';
import 'package:first_app/views/pages/welcome_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const App());
}
class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {

  @override
  void initState() {
    initThemeMode();
    super.initState();
  }

  void initThemeMode() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool mode = prefs.getBool(KConstants.isThemeModeKey) ?? false;
    isDarkModeNotifier.value = mode;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: isDarkModeNotifier, builder: (context, isDarkMode, child) {
      return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SMAs',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: isDarkMode ? Colors.deepPurple : Colors.purpleAccent,
          brightness: isDarkMode ? Brightness.dark : Brightness.light,
        ),
      ),
      home: WelcomePage(),
    );
    },);
  }
}
