import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../core/routes/app_route.gr.dart';
import '../../../../../global/shared_widget/nectar_brand_widgets.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../../../global/utils/assets_path.dart';

@RoutePage()
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NectarColors.backgroundLight,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            AssetsPath.fieldBG,
            fit: BoxFit.cover,
          ),
          // Bottom gradient overlay matching the Figma Rectangle 9 scrim for legibility.
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.45, 1.0],
                colors: [
                  const Color(0xFF0E1727).withValues(alpha: 0.15),
                  const Color(0xFF0E1727).withValues(alpha: 0.35),
                  const Color(0xFF0E1727).withValues(alpha: 0.85),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const NectarCarrotLogo(
                    size: 48,
                    monochromeColor: Colors.white,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Welcome\nto our store',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.08,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Get your groceries in as fast as one hour',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: NectarColors.backgroundLight.withValues(alpha: 0.7),
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: double.infinity,
                    height: 67,
                    child: ElevatedButton(
                      onPressed: () {
                        context.router.push(const SignInRoute());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NectarColors.primaryGreen,
                        foregroundColor: NectarColors.offWhiteButtonText,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(19),
                        ),
                      ),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: NectarColors.offWhiteButtonText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 44),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
