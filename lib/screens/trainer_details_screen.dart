import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/neon_button.dart';
import '../services/gym_state.dart';
import 'package:animate_do/animate_do.dart';

class TrainerDetailsScreen extends StatefulWidget {
  final bool isViewOnly; 

  const TrainerDetailsScreen({super.key, this.isViewOnly = false});

  @override
  State<TrainerDetailsScreen> createState() => _TrainerDetailsScreenState();
}

class _TrainerDetailsScreenState extends State<TrainerDetailsScreen> {
  final List<double> _receivedOptions = [750, 850, 1000,2000,2450,2700,4200,
                                         4500,5200,8000,8500, 9000,
                                         13000,15000,
                                         14000,
                                         ];
  final List<double> _ptOptions = [0, 250, 1800, 2000, 3000];
  double _selectedReceived = 750;
  double _selectedPT = 0;
  final TextEditingController _fineController = TextEditingController();
  final TextEditingController _regController = TextEditingController();
  bool _showSuccess = false;

  @override
  void dispose() {
    _fineController.dispose();
    _regController.dispose();
    super.dispose();
  }
  void _submitEntry(GymState state) {
    if (state.currentTrainer == null) return;

    final fine = double.tryParse(_fineController.text) ?? 0;
    final reg = double.tryParse(_regController.text) ?? 0;

    state.addEntry(state.currentTrainer!.id, _selectedReceived, fine, reg, _selectedPT);

    setState(() {
      _showSuccess = true;
      _fineController.clear();
      _regController.clear();
      _selectedPT = 0;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showSuccess = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final gymState = Provider.of<GymState>(context);
    final trainer = gymState.currentTrainer;

    if (trainer == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(color: AppTheme.primaryCyan),
              const SizedBox(height: 20),
              const Text(
                'Linking Trainer Profile...',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 10),
              const Text(
                'Make sure your profile exists in the database.',
                style: TextStyle(color: Colors.white38, fontSize: 12),
              ),
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  gymState.logout();
                  Navigator.of(context).pushReplacementNamed('/');
                },
                child: const Text('Logout', style: TextStyle(color: AppTheme.primaryPink)),
              ),
            ],
          ),
        ),
      );
    }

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
                      opacity: 0.2,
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
                            AppTheme.backgroundColor.withOpacity(0.9),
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
                   Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_back_ios, size: 16, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TRAINER PROFILE',
                            style: TextStyle(color: AppTheme.primaryCyan, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2),
                          ),
                          Text(
                            trainer.name,
                            style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w900),
                          ),
                        ],
                      ),
                      const Spacer(),
                      if (!widget.isViewOnly)
                        IconButton(
                          onPressed: () {
                            gymState.logout();
                            Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                          },
                          icon: const Icon(Icons.logout, color: AppTheme.primaryPink, size: 20),
                        ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // Summary Cards
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildStatCard('Fees', '₹ ${trainer.fees.toStringAsFixed(0)}', AppTheme.primaryCyan),
                        const SizedBox(width: 16),
                        _buildStatCard('PT', '₹ ${trainer.totalPT.toStringAsFixed(0)}', AppTheme.primaryGreen),
                        const SizedBox(width: 16),
                        _buildStatCard('Fines', '₹ ${trainer.totalFine.toStringAsFixed(0)}', AppTheme.primaryPink),
                        const SizedBox(width: 16),
                        _buildStatCard('Reg.', '₹ ${trainer.totalRegistration.toStringAsFixed(0)}', Colors.orangeAccent),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Form Area
                  if (!widget.isViewOnly) ...[
                    FadeInUp(
                      child: GlassCard(
                        blur: 20,
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  Icon(Icons.add_circle_outline, color: AppTheme.primaryCyan, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'NEW PAYMENT ENTRY',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                                  ),
                                ],
                              ),
                              const Divider(color: Colors.white10, height: 32),
                              
                              const Text('Select Fees Amount', style: TextStyle(fontSize: 12, color: Colors.white38, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 12),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                children: _receivedOptions.map((val) {
                                  bool isSelected = _selectedReceived == val;
                                  return InkWell(
                                    onTap: () => setState(() => _selectedReceived = val),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                      decoration: BoxDecoration(
                                        color: isSelected ? AppTheme.primaryCyan.withOpacity(0.1) : Colors.white.withOpacity(0.03),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: isSelected ? AppTheme.primaryCyan : Colors.white12),
                                      ),
                                      child: Text(
                                        '₹${val.toStringAsFixed(0)}',
                                        style: TextStyle(
                                          color: isSelected ? AppTheme.primaryCyan : Colors.white60,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      margin: const EdgeInsets.all(5),
                                    ),
                                  );
                                }).toList(),
                              ),
                              ),
                              const SizedBox(height: 24),

                              const Text('PT Amount', style: TextStyle(fontSize: 12, color: Colors.white38, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 12),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: _ptOptions.map((val) {
                                    bool isSelected = _selectedPT == val;
                                    return InkWell(
                                      onTap: () => setState(() => _selectedPT = val),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                                        decoration: BoxDecoration(
                                          color: isSelected ? AppTheme.primaryGreen.withOpacity(0.1) : Colors.white.withOpacity(0.03),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: isSelected ? AppTheme.primaryGreen : Colors.white12),
                                        ),
                                        child: Text(
                                          val == 0 ? 'None' : '₹${val.toStringAsFixed(0)}',
                                          style: TextStyle(
                                            color: isSelected ? AppTheme.primaryGreen : Colors.white60,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        margin: const EdgeInsets.all(5),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              const SizedBox(height: 24),

                              _buildEntryField('Fine Amount', Icons.money_off, _fineController),
                              _buildEntryField('Registration Amount', Icons.app_registration, _regController),
                              
                              const SizedBox(height: 32),
                              NeonButton(
                                text: 'Save Entry',
                                onPressed: () => _submitEntry(gymState),
                              ),
                              
                              if (_showSuccess)
                                FadeIn(
                                  child: Container(
                                    margin: const EdgeInsets.only(top: 16),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppTheme.primaryGreen.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.verified, size: 16, color: AppTheme.primaryGreen),
                                        SizedBox(width: 8),
                                        Text('SUCCESSFULLY SAVED', style: TextStyle(color: AppTheme.primaryGreen, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],

                  // History Area
                  const Text(
                    'PAYMENT HISTORY',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.white38),
                  ),
                  const SizedBox(height: 16),
                  
                  if (trainer.entries.isEmpty)
                    const Center(child: Padding(padding: EdgeInsets.all(40), child: Text('No entries yet', style: TextStyle(color: Colors.white24))))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: trainer.entries.length,
                      itemBuilder: (context, index) {
                        final entry = trainer.entries.reversed.toList()[index];
                        return FadeInUp(
                          delay: Duration(milliseconds: 50 * index),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.04),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.white.withOpacity(0.05)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${entry.date.day} ${_getMonthName(entry.date.month)}, ${entry.date.year}',
                                          style: const TextStyle(color: Colors.white38, fontSize: 11, fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 4),
                                        const Text(
                                          'Total Payment',
                                          style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '₹${entry.total.toStringAsFixed(0)}',
                                      style: const TextStyle(color: AppTheme.primaryGreen, fontSize: 20, fontWeight: FontWeight.w900),
                                    ),
                                  ],
                                ),
                                const Divider(color: Colors.white10, height: 24),
                                _buildDetailRow('Fees', '₹${entry.fees.toStringAsFixed(0)}', AppTheme.primaryCyan),
                                _buildDetailRow('PT', '₹${entry.ptAmount.toStringAsFixed(0)}', AppTheme.primaryGreen),
                                _buildDetailRow('Fine', '₹${entry.fineAmount.toStringAsFixed(0)}', AppTheme.primaryPink),
                                _buildDetailRow('Registration', '₹${entry.registrationAmount.toStringAsFixed(0)}', Colors.orangeAccent),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return GlassCard(
      borderColor: color.withOpacity(0.3),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 11, color: Colors.white38, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color,
                shadows: [Shadow(color: color.withOpacity(0.5), blurRadius: 10)],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: color.withOpacity(0.3), shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
            ],
          ),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildEntryField(String label, IconData icon, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white38, fontSize: 12),
          prefixIcon: Icon(icon, color: Colors.white24, size: 18),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.white10)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.primaryCyan)),
          filled: true,
          fillColor: Colors.white.withOpacity(0.02),
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
