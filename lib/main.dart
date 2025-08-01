import 'package:calculator/route/router.dart';
import 'package:calculator/theme/theme.dart';
import 'package:calculator/theme/util.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = MaterialTheme(createTextTheme(context, "Inter", "Barlow"));
    return MaterialApp.router(
      routerConfig: router,
      theme: appTheme.light(),
      darkTheme: appTheme.dark(),
      title: 'Flutter Calculator Title',
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
    );
  }
}
