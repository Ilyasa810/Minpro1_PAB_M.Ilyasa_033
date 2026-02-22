import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/pages/home_page.dart';
import 'providers/team_provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TeamProvider(),
      child: MaterialApp(
        title: 'Katalog Tim Sepakbola',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 0, 0, 0),
            primary: const Color.fromARGB(255, 0, 0, 0),
          ),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}
