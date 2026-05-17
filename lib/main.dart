import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:project_aether/core/theme/app_theme.dart';
import 'package:project_aether/features/dashboard/presentation/screens/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Try to initialize Firebase, but catch errors to allow UI to run if config is missing
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // In a production app, we would handle this properly.
    // We avoid empty catch blocks as per lint rules.
    debugPrint('Firebase initialization failed: $e');
  }

  runApp(const ProjectAetherApp());
}

class ProjectAetherApp extends StatelessWidget {
  const ProjectAetherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Aether',
      theme: AppTheme.darkTheme,
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
