import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'di/di.dart';

class HashClashApp extends StatefulWidget {
  const HashClashApp({super.key});

  @override
  State<HashClashApp> createState() => _HashClashAppState();
}

class _HashClashAppState extends State<HashClashApp> {
  @override
  Widget build(BuildContext context) => MaterialApp.router(
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
    ),
    routerConfig: getIt<RootStackRouter>().config(),
    debugShowCheckedModeBanner: false,
  );

  @override
  void dispose() {
    getIt<RootStackRouter>().dispose();
    super.dispose();
  }
}
