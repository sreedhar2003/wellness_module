import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wellness_module/screen/wellness_module/controller/wellness_module_controller.dart';
import 'package:wellness_module/screen/wellness_module/screen/wellness_module_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => WellnessModuleController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WellnessModuleScreen(),
    );
  }
}
