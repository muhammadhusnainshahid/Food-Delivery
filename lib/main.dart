import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:food_delivery/src/homePage.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // 👈 disable in release builds
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: const HomePage(),

      // 👇 Required for DevicePreview
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
    );
  }
}
