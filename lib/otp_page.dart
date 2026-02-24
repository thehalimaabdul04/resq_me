import 'package:flutter/material.dart';
import 'dart:async';
import 'home_page.dart';


class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());

  final List<FocusNode> _focusNodes =
      List.generate(6, (_) => FocusNode());

  Timer? _timer;
  int _secondsRemaining = 30;
  bool _canResend = false;

  /// Toggle this to see error UI
  final bool showError = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsRemaining = 30;
    _canResend = false;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() => _canResend = true);
        timer.cancel();
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = width > 600 ? width * 0.25 : 20.0;

    return Scaffold(
      backgroundColor: const Color.fromRGBO(247, 245, 243, 1),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            children: [
              const SizedBox(height: 16),

              /// Back button
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              const SizedBox(height: 8),

              /// Logo
              Image.asset(
                'assets/images/logo.png',
                height: 84,
                width: 72,
              ),

              const SizedBox(height: 24),

              const Text(
                "Verify Your Email",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 8),

              const Text(
                "Enter the 6-digit code sent to\nresqme@gmail.com to verify your account",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color.fromARGB(255, 112, 111, 111),
                ),
              ),

              const SizedBox(height: 32),

              /// OTP Boxes (AUTO MOVE)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return SizedBox(
                    width: 44,
                    height: 50,
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      textAlign: TextAlign.center,
                      onChanged: (value) =>
                          _onOtpChanged(value, index),
                      decoration: InputDecoration(
                        counterText: '',
                        filled: true,
                        fillColor:
                            const Color.fromARGB(255, 229, 229, 229),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: showError ? Colors.red : Colors.transparent,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                            color: showError ? Colors.red : Colors.transparent,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 12),

              if (showError)
                const Text(
                  "Invalid OTP. Please request for another code",
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),

              const SizedBox(height: 20),

              /// Resend Section (FUNCTIONAL)
              Column(
                children: [
                  const Text(
                    "Didn't receive code?",
                    style: TextStyle(
                      fontSize: 12,
                      color: Color.fromARGB(255, 112, 111, 111),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: _canResend
                            ? () {
                                _startTimer();
                                for (final c in _controllers) {
                                  c.clear();
                                }
                                _focusNodes.first.requestFocus();
                              }
                            : null,
                        child: Text(
                          "Resend code",
                          style: TextStyle(
                            color: _canResend
                                ? const Color.fromARGB(255, 63, 81, 181)
                                : Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _canResend
                            ? ""
                            : "00:${_secondsRemaining.toString().padLeft(2, '0')}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const Spacer(),

              /// Verify Button (still UI-only)
             SizedBox(
  width: double.infinity,
  height: 48,
  child: ElevatedButton(
    onPressed: () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 156, 154, 209),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
    ),
    child: const Text(
      "Verify",
      style: TextStyle(color: Colors.white),
    ),
  ),
),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}