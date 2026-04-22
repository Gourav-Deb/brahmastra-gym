import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../services/gym_state.dart';
import 'package:animate_do/animate_do.dart';
import 'trainer_details_screen.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gymState = Provider.of<GymState>(context);
    final trainers = gymState.trainers;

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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      FadeInDown(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ADMINISTRATION',
                              style: TextStyle(
                                color: AppTheme.primaryPink,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                            Text(
                              'Dashboard',
                              style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          gymState.logout();
                          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                        },
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryPink.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.logout, color: AppTheme.primaryPink, size: 20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  // Monthly Income Card
                  FadeInUp(
                    child: InkWell(
                      onTap: () => _showIncomeReport(context, gymState),
                      borderRadius: BorderRadius.circular(24),
                      child: GlassCard(
                        borderColor: AppTheme.primaryGreen.withOpacity(0.5),
                        blur: 20,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppTheme.primaryGreen.withOpacity(0.1),
                                Colors.transparent,
                              ],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'MONTHLY TOTAL INCOME',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  Icon(Icons.trending_up, color: AppTheme.primaryGreen.withOpacity(0.5)),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                '₹ ${gymState.monthlyIncome.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 42,
                                  fontWeight: FontWeight.w900,
                                  color: AppTheme.primaryGreen,
                                  shadows: [Shadow(color: AppTheme.primaryGreen, blurRadius: 20)],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.05),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'View Detailed Breakdown',
                                      style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(width: 4),
                                    Icon(Icons.chevron_right, color: Colors.white54, size: 14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                  
                  const Text(
                    'GYM TRAINERS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                      color: Colors.white38,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Trainer Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: trainers.length,
                    itemBuilder: (context, index) {
                      final trainer = trainers[index];
                      final isEven = index % 2 == 0;
                      final cardColor = isEven ? AppTheme.primaryCyan : AppTheme.primaryPink;
                      
                      return FadeInUp(
                        delay: Duration(milliseconds: 100 * index),
                        child: InkWell(
                          onTap: () {
                             gymState.selectTrainer(trainer.id); 
                             Navigator.push(
                               context,
                               MaterialPageRoute(builder: (context) => const TrainerDetailsScreen(isViewOnly: true)),
                             );
                          },
                          borderRadius: BorderRadius.circular(24),
                          child: GlassCard(
                            borderColor: cardColor.withOpacity(0.3),
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: cardColor.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.person_outline, size: 32, color: cardColor),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    trainer.name,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 14,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '₹ ${trainer.totalGrand.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      color: cardColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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

  void _showIncomeReport(BuildContext context, GymState state) {
    final dailyData = state.getDailyTotalIncome();
    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => GlassCard(
        borderRadius: 30,
        blur: 30,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'REVENUE REPORT',
                        style: TextStyle(
                          color: AppTheme.primaryGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'Daily Breakdown',
                        style: AppTheme.darkTheme.textTheme.displayLarge?.copyWith(fontSize: 24),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, color: Colors.white24),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.builder(
                  itemCount: daysInMonth,
                  itemBuilder: (context, index) {
                    final day = index + 1;
                    final amount = dailyData[day] ?? 0;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: amount > 0 ? Colors.white.withOpacity(0.05) : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: amount > 0 ? AppTheme.primaryCyan.withOpacity(0.1) : Colors.white.withOpacity(0.03),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Day ${day.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              color: amount > 0 ? Colors.white : Colors.white24,
                              fontWeight: amount > 0 ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          Text(
                            '₹ ${amount.toStringAsFixed(0)}',
                            style: TextStyle(
                              color: amount > 0 ? AppTheme.primaryCyan : Colors.white24,
                              fontWeight: amount > 0 ? FontWeight.w900 : FontWeight.normal,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
