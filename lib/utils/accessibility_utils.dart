import 'package:flutter/material.dart';
import 'dart:math';

class AccessibilityUtils {
  // Mostrar snackbar accesible
  static void showAccessibleSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Semantics(
          liveRegion: true,
          child: Text(
            message,
            style: const TextStyle(fontSize: 16),
          ),
        ),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Verificar contraste de colores
  static double calculateLuminance(Color color) {
    // Convertir a valores relativos
    final r = color.red / 255.0;
    final g = color.green / 255.0;
    final b = color.blue / 255.0;
    
    // Aplicar gamma correction
    final rsRGB = r <= 0.03928 ? r / 12.92 : pow((r + 0.055) / 1.055, 2.4);
    final gsRGB = g <= 0.03928 ? g / 12.92 : pow((g + 0.055) / 1.055, 2.4);
    final bsRGB = b <= 0.03928 ? b / 12.92 : pow((b + 0.055) / 1.055, 2.4);
    
    return 0.2126 * rsRGB + 0.7152 * gsRGB + 0.0722 * bsRGB;
  }

  static bool hasSufficientContrast(Color background, Color foreground) {
    final backgroundLum = calculateLuminance(background);
    final foregroundLum = calculateLuminance(foreground);
    
    final lighter = backgroundLum > foregroundLum ? backgroundLum : foregroundLum;
    final darker = backgroundLum > foregroundLum ? foregroundLum : backgroundLum;
    
    final contrastRatio = (lighter + 0.05) / (darker + 0.05);
    return contrastRatio >= 4.5; // Estándar WCAG AA
  }

  // Obtener colores con contraste adecuado automáticamente
  static Color getContrastingColor(Color backgroundColor) {
    // Si el fondo es claro, usar texto oscuro; si es oscuro, usar texto claro
    return calculateLuminance(backgroundColor) > 0.5 
        ? Colors.black87 
        : Colors.white;
  }

  // Verificar y sugerir mejoras de contraste
  static Map<String, dynamic> analyzeContrast(Color background, Color foreground) {
    final contrastRatio = _calculateContrastRatio(background, foreground);
    final isSufficient = hasSufficientContrast(background, foreground);
    
    String suggestion = '';
    if (!isSufficient) {
      if (contrastRatio < 3.0) {
        suggestion = 'Contraste muy bajo. Considere usar colores más contrastantes.';
      } else {
        suggestion = 'Contraste insuficiente. Mejore la diferencia entre colores.';
      }
    }
    
    return {
      'contrastRatio': contrastRatio,
      'isSufficient': isSufficient,
      'suggestion': suggestion,
      'recommendedTextColor': getContrastingColor(background),
    };
  }

  static double _calculateContrastRatio(Color background, Color foreground) {
    final backgroundLum = calculateLuminance(background);
    final foregroundLum = calculateLuminance(foreground);
    
    final lighter = backgroundLum > foregroundLum ? backgroundLum : foregroundLum;
    final darker = backgroundLum > foregroundLum ? foregroundLum : backgroundLum;
    
    return (lighter + 0.05) / (darker + 0.05);
  }

  // Generar descripciones semánticas
  static String generateImageDescription(String imageName) {
    final descriptions = {
      'profile': 'Foto de perfil del usuario',
      'logo': 'Logo de la aplicación',
      'settings': 'Icono de configuración',
      'home': 'Icono de inicio',
    };
    return descriptions[imageName] ?? 'Imagen $imageName';
  }
}