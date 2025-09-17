// main.dart

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart'; // Your login screen file

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- SUPABASE CONFIGURATION ---
  // Easy to manage your backend credentials here
  await Supabase.initialize(
    url: 'YOUR_SUPABASE_URL', // 👈 Paste your URL here
    anonKey: 'YOUR_SUPABASE_ANON_KEY', // 👈 Paste your Anon Key here
  );
  // -----------------------------

  runApp(const MyApp());
}

// Helper to access the Supabase client easily
final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Routethala Driver',
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
