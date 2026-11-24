import 'package:flutter/material.dart';
import '../styles/login_style.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo Electrical Inventory
        Container(
          width: 190,
          height: 180,
          decoration: BoxDecoration(
            color: LoginStyle.background,
            borderRadius: BorderRadius.circular(38),
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: LoginStyle.primary.withValues(alpha: 0.15),
                blurRadius: 30,
                offset: const Offset(10, 12),
              ),
              const BoxShadow(
                color: Colors.white,
                blurRadius: 20,
                offset: Offset(-8, -8),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Gambar Logo
              Image.asset(
                'assets/images/logo1.png',
                width: 115,
                height: 115,
                fit: BoxFit.contain,
              ),

              // Tulisan tepat di bawah logo
              const Text(
                'ELECTRICAL INVENTORY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  color: Color(0xFF173B67),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        // Identitas Instansi
        const Text(
          'BBPPMPV BMTI',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            color: LoginStyle.primary,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          'SISTEM INVENTARIS PERALATAN',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
            color: LoginStyle.primaryDark,
          ),
        ),

        const SizedBox(height: 35),

        // Sambutan
        const Text(
          'Selamat Datang!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.8,
            color: LoginStyle.textPrimary,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          'Masuk untuk mengelola inventaris peralatan.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: LoginStyle.textSecondary,
          ),
        ),
      ],
    );
  }
}
