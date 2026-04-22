import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/gym_state.dart';
import 'theme/app_theme.dart';
import 'screens/role_selection_screen.dart';
import 'screens/login_screen.dart';
import 'screens/admin_panel_screen.dart';
import 'screens/trainer_details_screen.dart';
import 'firebase_options.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint("Firebase initialization error: $e");
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => GymState(),
      child: const BrahmastraGymApp(),
    ),
  );
}

class BrahmastraGymApp extends StatelessWidget {
  const BrahmastraGymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brahmastra Gym',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      // Change the initial home to AuthWrapper
      home: const AuthWrapper(),
      routes: {
        '/login': (context) => const LoginScreen(role: 'User'),
        '/admin': (context) => const AdminPanelScreen(),
        '/trainer': (context) => const TrainerDetailsScreen(),
      },
    );
  }
}

/// A wrapper widget that decides whether to show the Login/Role screen 
/// or the Dashboard based on whether the user is already logged in.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GymState>(
      builder: (context, gymState, child) {
        // 1. While Firebase is still loading the session
        if (!gymState.isAuthChecked) {
          return const Scaffold(
            backgroundColor: AppTheme.backgroundColor,
            body: Center(
              child: CircularProgressIndicator(color: AppTheme.primaryCyan),
            ),
          );
        }

        // 2. If user is logged in, show their respective dashboard
        if (gymState.currentUser != null) {
          if (gymState.userRole == 'Admin') {
            return const AdminPanelScreen();
          } else if (gymState.userRole == 'Trainer') {
            return const TrainerDetailsScreen();
          }
          // If role is still loading or undefined, show a loading state
          return const Scaffold(
            backgroundColor: AppTheme.backgroundColor,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppTheme.primaryCyan),
                  SizedBox(height: 20),
                  Text('Verifying Role...', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          );
        }

        // 3. Otherwise, show the Role Selection (Initial Login)
        return const RoleSelectionScreen();
      },
    );
  }
}
