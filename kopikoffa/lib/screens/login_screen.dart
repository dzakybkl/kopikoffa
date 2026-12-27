import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_assets.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/mobile_frame.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showInfo(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openMainNavigation() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const MainNavigationScreen(),
      ),
    );
  }

  void _submitLogin() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<KoffaProvider>().loginWithUsername(
      _usernameController.text.trim(),
    );
    _openMainNavigation();
  }

  void _loginWithGoogle() {
    context.read<KoffaProvider>().loginWithGoogle();
    _openMainNavigation();
  }

  OutlineInputBorder _loginBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MobileFrame(
      child: Scaffold(
        backgroundColor: AppColors.warmLatte,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Center(
                  child: Column(
                    children: <Widget>[
                      // TODO ASSET: Masukkan file gambar logo_kopikoffa.png ke folder kopikoffa/assets/images/
                      const AssetImageBox(
                        assetPath: AppAssets.logoKopikoffa,
                        width: 92,
                        height: 92,
                        fit: BoxFit.contain,
                        borderRadius: BorderRadius.all(Radius.circular(46)),
                        placeholder: AssetPlaceholderStyle.logo,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Kopi Koffa',
                        textAlign: TextAlign.center,
                        style: AppFonts.brandSplashLogin,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TextFormField(
                        controller: _usernameController,
                        textInputAction: TextInputAction.next,
                        style: AppFonts.loginInput,
                        decoration: InputDecoration(
                          hintText: 'Masukkan Username',
                          hintStyle: AppFonts.loginInputHint,
                          border: _loginBorder(AppColors.subtleBorder),
                          enabledBorder: _loginBorder(AppColors.subtleBorder),
                          focusedBorder: _loginBorder(
                            AppColors.roastBrown,
                            width: 1.5,
                          ),
                          errorBorder: _loginBorder(AppColors.dangerRed),
                          focusedErrorBorder: _loginBorder(
                            AppColors.dangerRed,
                          ),
                        ),
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Username wajib diisi';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        style: AppFonts.loginInput,
                        onFieldSubmitted: (_) => _submitLogin(),
                        decoration: InputDecoration(
                          hintText: 'Masukkan Password',
                          hintStyle: AppFonts.loginInputHint,
                          border: _loginBorder(AppColors.subtleBorder),
                          enabledBorder: _loginBorder(AppColors.subtleBorder),
                          focusedBorder: _loginBorder(
                            AppColors.roastBrown,
                            width: 1.5,
                          ),
                          errorBorder: _loginBorder(AppColors.dangerRed),
                          focusedErrorBorder: _loginBorder(
                            AppColors.dangerRed,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.roastBrown,
                            ),
                          ),
                        ),
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Password wajib diisi';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 6),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            _showInfo('Fitur Forgot Password belum tersedia.');
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.roastBrown,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 6,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Forgot Password?',
                            style: AppFonts.forgotPassword,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _submitLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.caramelAccent,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: AppFonts.poppinsButton(Colors.white),
                          ),
                          child: const Text('Login'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Divider(color: AppColors.subtleBorder),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'or',
                        style: AppFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.roastBrown,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Divider(color: AppColors.subtleBorder),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    onPressed: _loginWithGoogle,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.creamSurface,
                      foregroundColor: AppColors.roastBrown,
                      side: const BorderSide(color: AppColors.subtleBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: AppFonts.googleButton,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        // TODO ASSET: Masukkan file gambar google_logo.png ke folder kopikoffa/assets/images/
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Image.asset(
                            AppAssets.googleLogo,
                            fit: BoxFit.contain,
                            errorBuilder:
                                (
                                  BuildContext context,
                                  Object error,
                                  StackTrace? stackTrace,
                                ) {
                                  return const Icon(
                                    Icons.g_mobiledata_rounded,
                                    size: 24,
                                    color: AppColors.roastBrown,
                                  );
                                },
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Login With Google',
                          style: AppFonts.googleButton,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "Don't have account?",
                      style: AppFonts.createAccount,
                    ),
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: () {
                        _showInfo(
                          'Fitur Create a new account belum tersedia.',
                        );
                      },
                      borderRadius: BorderRadius.circular(4),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'Create a new account',
                          style: AppFonts.createAccount.copyWith(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
