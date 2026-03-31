
import 'package:flutter/material.dart';
import 'package:project/services/notification_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url:     'https://shotcrnrdeqzqhtehdvo.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNob3Rjcm5yZGVxenFodGVoZHZvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ5NDY5OTEsImV4cCI6MjA5MDUyMjk5MX0.HZkbGINSICYEu9jvr8C0CN_8mBdkuoZGTrybBF6VYsg',
  );
  await NotificationService.init();
  runApp(const CargoGuardianApp());
}

class CargoGuardianApp extends StatelessWidget {
  const CargoGuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:          'Cargo Guardian',
      debugShowCheckedModeBanner: false,
      themeMode:      ThemeMode.dark,
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: const ColorScheme.dark(
          primary:   Color(0xFF00E5B4),
          secondary: Color(0xFF1A1A2E),
          surface:   Color(0xFF16213E),
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0F1A),
        cardColor:               const Color(0xFF16213E),
      ),
      home: const DashboardScreen(),
    );
  }
}