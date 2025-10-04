import 'package:flutter/material.dart';
import 'package:recipe_social_media/theme.dart';
import 'package:recipe_social_media/screens/home_screen.dart';
import 'package:recipe_social_media/screens/login_screen.dart';
import 'package:recipe_social_media/supabase/supabase_config.dart';
import 'package:recipe_social_media/auth/supabase_auth_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initialize();
  runApp(const HearthApp());
}

class HearthApp extends StatelessWidget {
  const HearthApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hearth',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = SupabaseAuthManager();
    
    return StreamBuilder(
      stream: auth.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        
        if (auth.isAuthenticated) {
          return const HomeScreen();
        }
        
        return const LoginScreen();
      },
    );
  }
}
