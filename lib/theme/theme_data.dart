import 'package:material_ui/material_ui.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
        // primarySwatch: Colors.amber,
        // scaffoldBackgroundColor: Colors.grey[200]
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
        fontFamily: 'OpenSans Bold',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            textStyle: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'OpenSans Regular'
            ),
            backgroundColor: Colors.amber,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          color: Colors.amber,
          elevation: 4,
          shadowColor: Colors.black,
          titleTextStyle: TextStyle(
            fontSize: 16, 
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        useMaterial3: true,
      );
      
}