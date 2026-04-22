import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import 'login_screen.dart';
import 'package:animate_do/animate_do.dart';
import 'package:provider/provider.dart';
import '../services/gym_state.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background with proper full-screen coverage and overlay
          Positioned.fill(
            child: Container(
              color: AppTheme.backgroundColor,
              child: Stack(
                children: [
                   Positioned.fill(
                    child: Opacity(
                      opacity: 0.5,
                      child: Image.asset(
                        'assets/images/img.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF0A0A0A), Color(0xFF1A1A2E)],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Dark gradient overlay for modern look
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppTheme.backgroundColor.withOpacity(0.8),
                            AppTheme.backgroundColor,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SafeArea(
            child: Consumer<GymState>(
              builder: (context, gymState, child) {
                if (gymState.initError != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: GlassCard(
                        borderColor: AppTheme.primaryPink,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.error_outline, color: AppTheme.primaryPink, size: 48),
                              const SizedBox(height: 16),
                              const Text(
                                'Configuration Error',
                                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                gymState.initError!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white70),
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton(
                                onPressed: () {
                                   // Try re-initializing or just showing help
                                },
                                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryPink),
                                child: const Text('Check Documentation'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }

                return Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FadeInDown(
                          duration: const Duration(seconds: 1),
                          child: Column(
                            children: [
                              Text(
                                'BRAHMASTRA',
                                style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(
                                  fontSize: 42,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                  letterSpacing: 4,
                                ),
                              ),
                              Text(
                                'GYM',
                                style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(
                                  fontSize: 42,
                                  fontWeight: FontWeight.w900,
                                  color: AppTheme.primaryCyan,
                                  letterSpacing: 8,
                                  shadows: [
                                    Shadow(
                                      color: AppTheme.primaryCyan.withOpacity(0.5),
                                      blurRadius: 20,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        FadeIn(
                          delay: const Duration(milliseconds: 500),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.white24),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'CHOOSE YOUR ROLE',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white54,
                                letterSpacing: 3,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 80),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Wrap(
                            spacing: 24,
                            runSpacing: 24,
                            alignment: WrapAlignment.center,
                            children: [
                              FadeInLeft(
                                delay: const Duration(milliseconds: 800),
                                child: _RoleCard(
                                  title: 'Trainer',
                                  icon: Icons.fitness_center,
                                  color: AppTheme.primaryCyan,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LoginScreen(role: 'Trainer')),
                                    );
                                  },
                                ),
                              ),
                              FadeInRight(
                                delay: const Duration(milliseconds: 800),
                                child: _RoleCard(
                                  title: 'Admin',
                                  icon: Icons.shield_outlined,
                                  color: AppTheme.primaryPink,
                                  onTap: () {
                                     Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LoginScreen(role: 'Admin')),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _RoleCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: GlassCard(
        borderColor: color.withOpacity(0.3),
        blur: 15,
        child: Container(
          width: 160,
          height: 180,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              const SizedBox(height: 20),
              Text(
                title.toUpperCase(),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 30,
                height: 2,
                color: color,
              )
            ],
          ),
        ),
      ),
    );
  }
}
