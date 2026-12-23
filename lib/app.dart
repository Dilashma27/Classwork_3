import 'package:classwork_3/pages/dashboard_page.dart';
import 'package:classwork_3/theme/theme_data.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),
      home: const DashboardPage()
      
    );
  }
}