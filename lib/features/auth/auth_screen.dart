import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/mascot_widget.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 140),
              child: Column(
                children: [
                  // Mascot to keep the playful feel
                  const MascotWidget(size: 140, animate: true, mood: MascotMood.happy),
                  const SizedBox(height: 24),
                  
                  // Welcome badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: AppShadows.chip,
                      border: Border.all(color: AppColors.mango.withValues(alpha: 0.2), width: 2),
                    ),
                    child: Text('مَرحَبًا يا بَطَل! 🌟', style: AppTypography.titleMedium.copyWith(color: AppColors.mango)),
                  ),
                  const SizedBox(height: 24),
                  Text('تَسجيل الدُّخول', style: AppTypography.displayMedium),
                  const SizedBox(height: 8),
                  Text('أَدخِل مَعلوماتِكَ لِنَبدَأَ اللَّعِب!', style: AppTypography.bodyMedium),
                  const SizedBox(height: 32),
                  
                  // Email Input
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.card,
                      border: Border.all(color: AppColors.sky.withValues(alpha: 0.3), width: 2),
                    ),
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.right,
                      style: AppTypography.bodyLarge.copyWith(fontSize: 18),
                      decoration: InputDecoration(
                        hintText: 'البَريد الإِلِكترونِي',
                        hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.muted),
                        prefixIcon: const Icon(Icons.email_rounded, color: AppColors.sky, size: 28),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Password Input
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.card,
                      border: Border.all(color: AppColors.grape.withValues(alpha: 0.3), width: 2),
                    ),
                    child: TextField(
                      controller: _passwordController,
                      obscureText: true,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.right,
                      style: AppTypography.bodyLarge.copyWith(fontSize: 18),
                      decoration: InputDecoration(
                        hintText: 'كَلِمَة السِّر',
                        hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.muted),
                        prefixIcon: const Icon(Icons.lock_rounded, color: AppColors.grape, size: 28),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Bottom CTA
            Positioned(
              bottom: 24, left: 24, right: 24,
              child: Column(
                children: [
                  PopButton(
                    label: 'دُخُول', 
                    color: AppColors.mango,
                    onTap: () => Navigator.pushReplacementNamed(context, '/dashboard'), 
                    large: true, 
                    fullWidth: true,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('لَيسَ لَدَيكَ حِساب؟ ', style: AppTypography.bodyMedium.copyWith(color: AppColors.muted)),
                      GestureDetector(
                        onTap: () {},
                        child: Text('اِنضَمّ الآن!', style: AppTypography.titleMedium.copyWith(color: AppColors.mintDark)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
