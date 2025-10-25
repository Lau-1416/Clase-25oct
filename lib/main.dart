import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/accessible_form.dart';

void main() {
  runApp(const MyAccessibleApp());
}

class MyAccessibleApp extends StatelessWidget {
  const MyAccessibleApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configuración global de accesibilidad
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MaterialApp(
      title: 'App Accesible Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
        // Mejorar contraste en el tema
        scaffoldBackgroundColor: Colors.grey[50], // Fondo más claro para mejor contraste
        cardColor: Colors.white, // Tarjetas blancas para máximo contraste
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontSize: 16, 
            height: 1.5,
            color: Colors.black87, // Texto oscuro para mejor contraste
          ),
          bodyMedium: TextStyle(
            fontSize: 14, 
            height: 1.5,
            color: Colors.black87, // Texto oscuro para mejor contraste
          ),
          headlineLarge: TextStyle(
            color: Colors.black87, // Títulos con mejor contraste
            fontWeight: FontWeight.bold,
          ),
        ),
        // Configurar colores de contraste para accesibilidad
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
          // Asegurar contraste adecuado
          onSurface: Colors.black87, // Texto sobre superficie
          onBackground: Colors.black87, // Texto sobre fondo
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        // Mejorar contraste en tema oscuro también
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontSize: 16, 
            height: 1.5,
            color: Colors.white, // Texto claro en tema oscuro
          ),
          bodyMedium: TextStyle(
            fontSize: 14, 
            height: 1.5,
            color: Colors.white, // Texto claro en tema oscuro
          ),
        ),
      ),
      home: const AccessibleFormScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}