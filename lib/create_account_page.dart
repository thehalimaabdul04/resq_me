import 'package:flutter/material.dart';
import 'package:resq_me/otp_page.dart';

class CreateAccountPage extends StatefulWidget {
  const CreateAccountPage({super.key});

  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  String password = '';
  String confirmPassword = '';
  bool showPassword = false;
  bool showConfirmPassword = false;
  bool agreed = false;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 249, 250),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width > 600 ? width * 0.25 : 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              /// Logo
              Center(
                child: Image.asset(
                  'assets/images/logo.png',
                  height: 84,
                  width: 72,
                ),
              ),
                 SizedBox(height: 16),
                 Center(
                   child: Text("Emergency help. One tap away.",
                     textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.black87), 
                   ),
                 ),
                 
                 
              
              const SizedBox(height: 12),

              /// Email
              _input("resqme@gmail.com"),

              const SizedBox(height: 12),
              /// Password
              
             /// Password
_input(
  "Password",
  obscure: !showPassword,
  onChanged: (v) => setState(() => password = v),
  suffix: IconButton(
    icon: Icon(
      showPassword ? Icons.visibility : Icons.visibility_off,
    ),
    onPressed: () {
      setState(() => showPassword = !showPassword);
    },
  ),
),

const SizedBox(height: 12),

/// Confirm Password
_input(
  "Confirm Password",
  obscure: !showConfirmPassword,
  onChanged: (v) => setState(() => confirmPassword = v),
  suffix: IconButton(
    icon: Icon(
      showConfirmPassword ? Icons.visibility : Icons.visibility_off,
    ),
    onPressed: () {
      setState(() => showConfirmPassword = !showConfirmPassword);
    },
  ),
),

const SizedBox(height: 6),
                 const SizedBox(height: 6),

Row(
  children: [
    Icon(
      confirmPassword.isEmpty
          ? Icons.radio_button_unchecked
          : confirmPassword == password
              ? Icons.check_circle
              : Icons.cancel,
      size: 16,
      color: confirmPassword.isEmpty
          ? Colors.grey
          : confirmPassword == password
              ? Colors.green
              : Colors.red,
    ),
    const SizedBox(width: 6),
    Text(
      confirmPassword.isEmpty
          ? "Re-enter your password"
          : confirmPassword == password
              ? "Passwords match"
              : "Passwords do not match",
      style: const TextStyle(fontSize: 12),
    ),
  ],
),
              

              const SizedBox(height: 8),

              /// Password strength (UI only)
              _passwordStrengthBar(),

              const SizedBox(height: 8),

              /// Password rules (UI only)
              _passwordRules(),

              const SizedBox(height: 16),

              /// Terms
              Row(
                children: [
                  Checkbox(
                    value: agreed,
                    onChanged: (v) => setState(() => agreed = v!),
                  ),
                  const Expanded(
                    child: Text(
                      "I agree to the Terms of Service and Privacy Policy",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// Button (UI only)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: agreed ? () {
                    Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const OtpPage(),
              ),
            );
                  } 
                  : null, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: agreed ? const Color.fromARGB(255, 150, 148, 168) : const Color.fromARGB(255, 141, 138, 138),
                  ),
                  child: const Text("Get OTP",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= HELPERS =================

  Widget _input(
  String hint, {
  bool obscure = false,
  Widget? suffix,
  Function(String)? onChanged,
}) {
  return TextField(
    obscureText: obscure,
    onChanged: onChanged,
    decoration: _decoration(hint).copyWith(
      suffixIcon: suffix,
    ),
  );
}

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _passwordStrengthBar() {
    double strength = password.isEmpty
        ? 0
        : password.length < 6
            ? 0.3
            : password.length < 10
                ? 0.6
                : 1.0;

    Color color = strength < 0.4
        ? Colors.red
        : strength < 0.8
            ? Colors.orange
            : Colors.green;

    return LinearProgressIndicator(
      value: strength,
      color: color,
      backgroundColor: Colors.grey.shade300,
      minHeight: 6,
    );
  }

  Widget _passwordRules() {
    return Column(
      children: [
        _rule("At least 8 characters", password.length >= 8),
        _rule("Uppercase letter", password.contains(RegExp(r'[A-Z]'))),
        _rule("Lowercase letter", password.contains(RegExp(r'[a-z]'))),
        _rule("Number", password.contains(RegExp(r'[0-9]'))),
        _rule(
            "Special character",
            password.contains(RegExp(r'[!@#\$&*~]'))),
      ],
    );
  }

  Widget _rule(String text, bool active) {
    return Row(
      children: [
        Icon(
          active ? Icons.check_circle : Icons.radio_button_unchecked,
          size: 16,
          color: active ? Colors.green : Colors.grey,
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
