import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:productcatalogapp/features/Common/presentation/screens/main_nav_holder.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Product Catalog App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: BottomNavControllerScreen(),
    );
  }
}
