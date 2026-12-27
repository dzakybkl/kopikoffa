import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/app_assets.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/mobile_frame.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _backgroundAnimation;
  late final Animation<double> _logoScaleAnimation;
  late final Animation<double> _titleAnimation;
  bool _isGetStartedVisible = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2300),
    );
    _backgroundAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3913, 0.6957, curve: Curves.easeInOut),
    );
    _logoScaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3913, 0.6957, curve: Curves.easeOutCubic),
    );
    _titleAnimation = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.6957, 1.0, curve: Curves.easeOut),
    );
    _controller.addStatusListener(_handleAnimationStatus);
    _controller.forward();
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted) {
      setState(() {
        _isGetStartedVisible = true;
      });
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  void _openLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MobileFrame(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, Widget? _) {
          final Color background = Color.lerp(
            AppColors.espressoDark,
            AppColors.warmLatte,
            _backgroundAnimation.value,
          )!;
          final double titleProgress = _titleAnimation.value;

          return Scaffold(
            backgroundColor: background,
            body: SafeArea(
              child: Stack(
                children: <Widget>[
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Transform.scale(
                          scale: 1.0 + (_logoScaleAnimation.value * 0.4),
                          child: const _SplashLogo(),
                        ),
                        const SizedBox(height: 22),
                        Opacity(
                          opacity: titleProgress,
                          child: Transform.translate(
                            offset: Offset(0, (1 - titleProgress) * 12),
                            child: Text(
                              'Kopi Koffa',
                              style: AppFonts.brandSplashLogin,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 40,
                    child: AnimatedSlide(
                      duration: const Duration(milliseconds: 350),
                      curve: Curves.easeOut,
                      offset: _isGetStartedVisible
                          ? Offset.zero
                          : const Offset(0, 0.3),
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOut,
                        opacity: _isGetStartedVisible ? 1 : 0,
                        child: IgnorePointer(
                          ignoring: !_isGetStartedVisible,
                          child: SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              onPressed: _openLogin,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.creamSurface,
                                foregroundColor: AppColors.textBrownDeep,
                                elevation: 0,
                                shape: const StadiumBorder(),
                                textStyle: AppFonts.poppinsButton(
                                  AppColors.textBrownDeep,
                                ),
                              ),
                              child: const Text('Get Started'),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SplashLogo extends StatelessWidget {
  const _SplashLogo();

  @override
  Widget build(BuildContext context) {
    // TODO ASSET: Masukkan file gambar logo_kopikoffa.png ke folder kopikoffa/assets/images/
    return const AssetImageBox(
      assetPath: AppAssets.logoKopikoffa,
      width: 104,
      height: 104,
      fit: BoxFit.contain,
      borderRadius: BorderRadius.all(Radius.circular(52)),
      placeholder: AssetPlaceholderStyle.logo,
    );
  }
}
