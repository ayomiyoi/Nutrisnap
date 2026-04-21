import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../services/auth_service.dart'; // Pastikan path benar
import '../../../core/routes/app_routes.dart'; // Pastikan path benar


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthService _authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  bool _showPassword = false;
  bool _isLoading = false; // State loading

  // Brand Colors
  static const Color _green = Color(0xFF4CAF50);
  static const Color _textDark = Color(0xFF333333);
  static const Color _grey = Colors.grey;
  static const Color _border = Color(0xFFDDDDDD);

  Future<void> _handleGoogleLogin() async {
    setState(() => _isLoading = true);
    
    try {
      final user = await _authService.signInWithGoogle();
      
      if (user != null) {
        // CEK APAKAH PROFIL LENGKAP
        bool isComplete = await _authService.isProfileComplete(user.uid);
        
        if (!mounted) return;

        if (isComplete) {
          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (route) => false);
        } else {
          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.setupProfile, (route) => false);
        }
      }
    } catch (e) {
      _showAlert('Login Gagal', e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator(color: _green))
        : SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),
                const Center(
                  child: Icon(Icons.eco, size: 80, color: _green),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Selamat Datang Kembali",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _textDark),
                ),
                const SizedBox(height: 40),
                
                // Tombol Login Google (Utama)
                _socialButton(
                  icon: FontAwesomeIcons.google,
                  label: "Masuk dengan Google",
                  onTap: _handleGoogleLogin,
                ),
                
                const SizedBox(height: 24),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text("Atau", style: TextStyle(color: _grey)),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 24),

                // Form Email (Untuk pengembangan kedepan)
                _buildTextField(controller: _emailController, label: "Email", hint: "user@email.com"),
                const SizedBox(height: 16),
                _buildPasswordField(),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () => _showAlert("Info", "Gunakan Login Google untuk saat ini."),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _green,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text("Masuk", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),
                
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Belum punya akun? "),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, AppRoutes.register),
                      child: const Text("Daftar Sekarang", style: TextStyle(color: _green, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
    );
  }

  // --- Widget Helpers ---
  Widget _buildTextField({required TextEditingController controller, required String label, required String hint}) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(borderSide: const BorderSide(color: _green), borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _buildPasswordField() {
    return TextField(
      controller: _passwordController,
      obscureText: !_showPassword,
      decoration: InputDecoration(
        labelText: "Kata Sandi",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        suffixIcon: IconButton(
          icon: Icon(_showPassword ? Icons.visibility : Icons.visibility_off),
          onPressed: () => setState(() => _showPassword = !_showPassword),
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