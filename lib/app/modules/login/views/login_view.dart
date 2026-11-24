import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/login_controller.dart';
import '../styles/login_style.dart';
import '../widgets/google_login_button.dart';
import '../widgets/login_header.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LoginStyle.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Stack(
                  children: [
                    // Dekorasi kiri atas
                    Positioned(
                      top: -100,
                      left: -100,
                      child: _decorationCircle(220),
                    ),

                    // Dekorasi kanan tengah
                    Positioned(
                      top: 300,
                      right: -100,
                      child: _decorationCircle(180),
                    ),

                    // Dekorasi kanan bawah
                    Positioned(
                      bottom: -100,
                      right: -100,
                      child: _decorationCircle(220),
                    ),

                    // Logo Kemendikdasmen pojok kiri atas
                    Positioned(
                      top: 15,
                      left: 20,
                      child: Image.asset(
                        'assets/images/logo_kemendikdasmen.png',
                        width: LoginStyle.logoKemendikdasmenWidth,
                        fit: BoxFit.contain,
                      ),
                    ),

                    // Konten login
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: Column(
                        children: [
                          const SizedBox(height: 100),
                          const LoginHeader(),
                          const SizedBox(height: 40),

                          // Tombol Google
                          const GoogleLoginButton(),
                          const SizedBox(height: 22),

                          // Informasi keamanan
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.verified_user_outlined,
                                size: 16,
                                color: LoginStyle.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Login aman menggunakan akun Google',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: LoginStyle.textSecondary,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 45),

                          // Footer
                          const Text(
                            'BBPPMPV BMTI  •  KEMENDIKDASMEN',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              color: LoginStyle.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 25),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _decorationCircle(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: LoginStyle.primary.withValues(alpha: 0.035),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.8),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: LoginStyle.primary.withValues(alpha: 0.04),
            blurRadius: 25,
          ),
        ],
      ),
    );
  }
}