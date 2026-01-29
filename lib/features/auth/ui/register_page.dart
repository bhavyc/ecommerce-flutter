import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/auth_provider.dart';
import 'auth_shell.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final referralC = TextEditingController();

  bool _showPass = false;
  String? _error;

  @override
  void dispose() {
    nameC.dispose();
    emailC.dispose();
    passC.dispose();
    referralC.dispose();
    super.dispose();
  }

  String? _validateName(String? v) {
    final s = (v ?? "").trim();
    if (s.isEmpty) return "Name is required";
    if (s.length < 2) return "Enter a valid name";
    return null;
  }

  String? _validateEmail(String? v) {
    final s = (v ?? "").trim();
    if (s.isEmpty) return "Email is required";
    final ok = RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$").hasMatch(s);
    if (!ok) return "Enter a valid email";
    return null;
  }

  String? _validatePassword(String? v) {
    final s = (v ?? "");
    if (s.isEmpty) return "Password is required";
    if (s.length < 6) return "Minimum 6 characters";
    return null;
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    try {
      await context.read<AuthProvider>().register(
            name: nameC.text.trim(),
            email: emailC.text.trim(),
            password: passC.text.trim(),
            referralCode: referralC.text.trim(),
          );

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/home");
    } catch (e) {
  // ✅ Asli error message show karein (e.toString() se "Exception:" hatane ke liye replace use kiya)
  setState(() => _error = e.toString().replaceAll("Exception: ", ""));
}
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Stack(
      children: [
        AuthShell(
          title: "Create account",
          subtitle: "Register to continue.",
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_error != null) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.red.withOpacity(0.25)),
                  ),
                  child: Text(
                    _error!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameC,
                      textInputAction: TextInputAction.next,
                      validator: _validateName,
                      decoration: const InputDecoration(
                        labelText: "Full Name",
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: emailC,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: _validateEmail,
                      decoration: const InputDecoration(
                        labelText: "Email",
                        prefixIcon: Icon(Icons.mail_outline),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: passC,
                      obscureText: !_showPass,
                      textInputAction: TextInputAction.next,
                      validator: _validatePassword,
                      decoration: InputDecoration(
                        labelText: "Password",
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          onPressed: () => setState(() => _showPass = !_showPass),
                          icon: Icon(_showPass ? Icons.visibility_off : Icons.visibility),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextFormField(
                      controller: referralC,
                      textInputAction: TextInputAction.done,
                      decoration: const InputDecoration(
                        labelText: "Referral Code (optional)",
                        prefixIcon: Icon(Icons.card_giftcard_outlined),
                      ),
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: auth.loading ? null : _submit,
                        child: const Text("Create Account"),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Center(
                      child: TextButton(
                        onPressed: auth.loading ? null : () => Navigator.pop(context),
                        child: const Text("Already have an account? Login"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (auth.loading)
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.12),
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
