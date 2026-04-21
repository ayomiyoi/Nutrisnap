import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../services/auth_service.dart';
import '../../../core/routes/app_routes.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  static const Color _green = Color(0xFF4CAF50);
  static const Color _textDark = Color(0xFF333333);
  static const Color _border = Color(0xFFDDDDDD);

  Future<void> _handleGoogleRegister() async {
    setState(() => _isLoading = true);
    try {
      final user = await _authService.signInWithGoogle();
      if (user != null) {
        // Sesuai alur, pendaftar baru pasti belum isi profil
        if (!mounted) return;
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.setupProfile, (route) => false);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: const BackButton(color: Colors.black)),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: _green))
          : Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text("Buat Akun Baru", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: _textDark)),
                  const SizedBox(height: 8),
                  const Text("Mulai perjalanan hidup sehatmu dengan NutriSnap.", style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 48),
                  
                  _socialButton(
                    icon: FontAwesomeIcons.google,
                    label: "Daftar dengan Google",
                    onTap: _handleGoogleRegister,
                  ),
                  
                  const SizedBox(height: 32),
                  const Text(
                    "Dengan mendaftar, Anda menyetujui Ketentuan Layanan dan Kebijakan Privasi kami.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Sudah punya akun? "),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Text("Masuk", style: TextStyle(color: _green, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _socialButton({required FaIconData icon, required String label, required VoidCallback onTap}) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: FaIcon(icon, color: _textDark, size: 20),
      label: Text(label, style: const TextStyle(color: _textDark, fontSize: 16)),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: const BorderSide(color: _border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}