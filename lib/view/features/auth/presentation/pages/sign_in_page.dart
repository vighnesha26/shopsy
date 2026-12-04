import 'dart:math' as math;
import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../../core/routes/app_route.gr.dart';
import '../../../../../global/shared_widget/nectar_brand_widgets.dart';
import '../../../../../global/theme/nectar_colors.dart';
import '../../../../../global/utils/assets_path.dart';

@RoutePage()
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _phoneController = TextEditingController();
  String _dialCode = '+880';

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _navigateToHome() {
    context.router.replaceAll([DashboardRoute()]);
  }

  void _toggleDialCode() {
    setState(() {
      _dialCode = _dialCode == '+880' ? '+91' : '+880';
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final headerHeight = (screenHeight * 0.40).clamp(240.0, 374.0);

    return Scaffold(
      backgroundColor: NectarColors.backgroundLight,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SignInHeroHeader(height: headerHeight),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    'Get your groceries\nwith nectar',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w600,
                      color: NectarColors.titleBlack,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _PhoneInputField(
                    dialCode: _dialCode,
                    controller: _phoneController,
                    onTapFlag: _toggleDialCode,
                    onSubmit: _navigateToHome,
                  ),
                  const SizedBox(height: 36),
                  const Center(
                    child: Text(
                      'Or connect with social media',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: NectarColors.secondaryMutedGray,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  _SocialAuthButton(
                    label: 'Continue with Google',
                    backgroundColor: NectarColors.googleBlue,
                    icon: const GoogleGIcon(size: 24),
                    onPressed: _navigateToHome,
                  ),
                  const SizedBox(height: 20),
                  _SocialAuthButton(
                    label: 'Continue with Facebook',
                    backgroundColor: NectarColors.facebookBlue,
                    icon: const FacebookFIcon(size: 24),
                    onPressed: _navigateToHome,
                  ),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignInHeroHeader extends StatelessWidget {
  const _SignInHeroHeader({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRect(
            child: Transform.rotate(
              angle: -0.18,
              child: Transform.scale(
                scale: 1.28,
                child: Image.asset(
                  AssetsPath.field3,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // Soft frosted wash + bottom fade into #FCFCFC matching Figma Rectangle 16/17.
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1.2, sigmaY: 1.2),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.55, 1.0],
                  colors: [
                    NectarColors.backgroundLight.withValues(alpha: 0.28),
                    NectarColors.backgroundLight.withValues(alpha: 0.15),
                    NectarColors.backgroundLight,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 8,
            right: 22,
            child: Transform.rotate(
              angle: -142.13 * math.pi / 180,
              child: const Opacity(
                opacity: 0.8,
                child: NectarCarrotLogo(size: 28),
              ),
            ),
          ),
          if (context.router.canPop())
            Positioned(
              top: MediaQuery.paddingOf(context).top + 8,
              left: 12,
              child: IconButton(
                onPressed: () => context.router.maybePop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: NectarColors.darkInk,
                  size: 20,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PhoneInputField extends StatelessWidget {
  const _PhoneInputField({
    required this.dialCode,
    required this.controller,
    required this.onTapFlag,
    required this.onSubmit,
  });

  final String dialCode;
  final TextEditingController controller;
  final VoidCallback onTapFlag;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: NectarColors.cardBorder, width: 1),
        ),
      ),
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          InkWell(
            onTap: onTapFlag,
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CountryFlagBadge(dialCode: dialCode),
                  const SizedBox(width: 12),
                  Text(
                    dialCode,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: NectarColors.titleBlack,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => onSubmit(),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: NectarColors.titleBlack,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 8),
                hintText: 'Mobile number',
                hintStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: NectarColors.mutedGray,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: onSubmit,
            tooltip: 'Continue with phone',
            icon: Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: NectarColors.primaryGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialAuthButton extends StatelessWidget {
  const _SocialAuthButton({
    required this.label,
    required this.backgroundColor,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final Color backgroundColor;
  final Widget icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 67,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: NectarColors.backgroundLight,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(19),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 28),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: icon,
            ),
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: NectarColors.backgroundLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
