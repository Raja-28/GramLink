import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';
import '../widgets/language_selection_widget.dart';
import 'otp_screen.dart'; // Import the OTP screen for navigation

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _mobileController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  /// Validates the form, simulates sending an OTP, and navigates to the OTP screen.
  Future<void> _sendOtp() async {
    // 1. Validate the form to ensure a 10-digit number was entered.
    if (!_formKey.currentState!.validate()) {
      return;
    }
    // Dismiss the keyboard to prevent user from re-tapping while loading.
    FocusScope.of(context).unfocus();

    // 2. Set the loading state to give the user visual feedback.
    setState(() {
      _isLoading = true;
    });

    // 3. Simulate a 1-second network delay to mimic a real API call.
    await Future.delayed(const Duration(seconds: 1));

    // A safety check in case the user has navigated away from the screen.
    if (!mounted) return;

    // 4. Navigate to the OTP screen, passing the phone number along.
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OtpScreen(phoneNumber: _mobileController.text),
      ),
    );

    // 5. Reset the loading state after navigation.
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          // Allows dismissing the keyboard by tapping anywhere on the screen.
          onTap: () => FocusScope.of(context).unfocus(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 60),
                  // App Logo
                  Icon(Icons.grass, size: 80, color: Theme.of(context).colorScheme.primary),
                  const SizedBox(height: 20),
                  // Welcome Text
                  Text(
                    "Welcome to GramLink",
                    style: textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "Connect with your community.",
                    style: textTheme.bodyLarge?.copyWith(color: colors.secondary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  // Language Selection Widget
                  const LanguageSelectionWidget(),
                  const SizedBox(height: 30),
                  // Mobile Number Input Field
                  TextFormField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: "Mobile Number",
                      prefixText: "+91 ",
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length != 10) {
                        return 'Please enter a valid 10-digit number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),
                  // Primary Action Button
                  PrimaryButton(
                    text: _isLoading ? 'Sending...' : "Send OTP",
                    // Disable the button while loading to prevent multiple clicks.
                    onPressed: _isLoading ? () {} : _sendOtp,
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

