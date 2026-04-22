import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import 'admin_panel_screen.dart';
import 'trainer_details_screen.dart';
import '../services/gym_state.dart';
import 'package:animate_do/animate_do.dart';

class LoginScreen extends StatefulWidget {
  final String role;

  const LoginScreen({super.key, required this.role});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin(GymState gymState) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final success = await gymState.loginWithEmail(
        _emailController.text.trim(), 
        _passwordController.text
      );

      if (success) {
        if (mounted) {
          if (gymState.userRole == 'Admin') {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const AdminPanelScreen()),
              (route) => false,
            );
          } else {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const TrainerDetailsScreen()),
              (route) => false,
            );
          }
        }
      } else {
        setState(() => _errorMessage = "Invalid email or password");
      }
    } catch (e) {
      setState(() => _errorMessage = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gymState = Provider.of<GymState>(context, listen: false);

    return Scaffold(
      body: Stack(
        children: [
          // Premium Background
          Positioned.fill(
            child: Container(
              color: AppTheme.backgroundColor,
              child: Stack(
                children: [
                   Positioned.fill(
                    child: Opacity(
                      opacity: 0.3,
                      child: Image.asset(
                        'assets/images/img.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(),
                      ),
                    ),
                  ),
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  FadeInDown(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.role.toUpperCase(),
                          style: TextStyle(
                            color: widget.role == 'Admin' ? AppTheme.primaryPink : AppTheme.primaryCyan,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          ),
                        ),
                        Text(
                          'Welcome Back',
                          style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  FadeInUp(
                    child: GlassCard(
                      blur: 20,
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            _buildTextField('Email Address', Icons.email_outlined, _emailController),
                            const SizedBox(height: 24),
                            _buildTextField('Password', Icons.lock_outline, _passwordController, isPassword: true),
                            
                            if (_errorMessage != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 24),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppTheme.primaryPink.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppTheme.primaryPink.withOpacity(0.3)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.error_outline, color: AppTheme.primaryPink, size: 18),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          _errorMessage!,
                                          style: const TextStyle(color: AppTheme.primaryPink, fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                            const SizedBox(height: 40),
                            if (_isLoading)
                              const CircularProgressIndicator(color: AppTheme.primaryCyan)
                            else
                              NeonButton(
                                text: 'Login',
                                onPressed: () => _handleLogin(gymState),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon, TextEditingController? controller, {bool isPassword = false}) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: const TextStyle(color: Colors.white38),
        prefixIcon: Icon(icon, color: widget.role == 'Admin' ? AppTheme.primaryPink : AppTheme.primaryCyan),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white10),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: widget.role == 'Admin' ? AppTheme.primaryPink : AppTheme.primaryCyan),
        ),
        filled: true,
        fillColor: Colors.white.withOpacity(0.02),
      ),
    );
  }
}
