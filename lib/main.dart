import 'package:flutter/material.dart';
import 'screens/welcome.dart';
import 'theme.dart';

void main() => runApp(const QueueSenseApp());

class QueueSenseApp extends StatelessWidget {
  const QueueSenseApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'QueueSense',
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        home: const WelcomeScreen(),
      );
}
