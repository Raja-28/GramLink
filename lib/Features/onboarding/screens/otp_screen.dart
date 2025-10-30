import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import '../../../widgets/primary_button.dart';
// OLD import '../../home/screens/home_screen.dart';
import '../../home/screens/main_scaffold.dart'; // <-- CORRECTED: The final destination is the main scaffold

/// A screen for users to enter the 6-digit OTP they received.
/// In this mock flow, any 6-digit code is accepted as valid.
class OtpScreen extends StatefulWidget {
  const OtpScreen({
    super.key,
    required this.phoneNumber,
  });

  final String phoneNumber;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _pinController = TextEditingController();
  bool _isLoading = false;
  // Timer logic is kept for a good user experience, even without a real backend.
  static const int _resendCooldownSeconds = 30;
  late int _countdown;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _countdown = _resendCooldownSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_countdown > 0) {
        setState(() {
          _countdown--;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  /// Simulates resending an OTP and provides user feedback.
  void _resendOtp() {
    if (_countdown == 0) {
      print('Simulating resending OTP to ${widget.phoneNumber}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('A new OTP has been sent (simulated).')),
      );
      _startTimer();
    }
  }

  /// Simulates OTP verification. Accepts any 6-digit code as valid.
  Future<void> _verifyOtp() async {
    if (_pinController.text.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 6-digit OTP')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate a 1-second verification delay.
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    // --- THIS IS THE CORRECTED NAVIGATION ---
    // On successful "verification", navigate to the MainScaffold and remove all
    // previous screens (Login, OTP) from the navigation stack.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainScaffold()),
          (route) => false, // This predicate removes all routes.
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify Number'),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),
            Text(
              'Enter the 6-digit code',
              style: textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'sent to +91 ${widget.phoneNumber}',
              style: textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            // The pinput package provides a polished OTP input field.
            Pinput(
              controller: _pinController,
              length: 6,
              autofocus: true,
              onCompleted: (pin) => _verifyOtp(), // Auto-verify when 6 digits are entered.
            ),
            const SizedBox(height: 40),
            PrimaryButton(
              text: _isLoading ? "Verifying..." : "Verify",
              onPressed: _isLoading ? () {} : _verifyOtp,
            ),
            const SizedBox(height: 20),
            // Resend OTP button with a countdown timer.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Didn't receive the code? "),
                TextButton(
                  onPressed: _countdown == 0 ? _resendOtp : null,
                  child: Text(
                    _countdown == 0
                        ? 'Resend Code'
                        : 'Resend in $_countdown\s',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

