import 'dart:async';
import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';

/// A screen that shows a visual, step-by-step tracker for an order's progress.
class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  int _currentStep = 0;
  Timer? _timer;

  // List of steps for the order tracking process.
  final List<String> _steps = [
    'Order Placed',
    'Order Accepted by Shop',
    'Order is Being Packed',
    'Order is On Its Way',
    'Order Delivered',
  ];

  @override
  void initState() {
    super.initState();
    // Simulate the order progressing every 3 seconds.
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentStep < _steps.length - 1) {
        setState(() {
          _currentStep++;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Your Order'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // Using the Stepper widget to create the visual tracker.
            Stepper(
              currentStep: _currentStep,
              controlsBuilder: (context, details) => const SizedBox.shrink(), // Hides default buttons
              steps: List.generate(_steps.length, (index) {
                return Step(
                  title: Text(_steps[index]),
                  content: Text('Your order is now at the "${_steps[index]}" stage.'),
                  isActive: _currentStep >= index,
                  state: _currentStep > index ? StepState.complete : StepState.indexed,
                );
              }),
            ),
            // Show a "Vouch" button when the order is delivered.
            if (_currentStep == _steps.length - 1)
              Padding(
                padding: const EdgeInsets.only(top: 32.0),
                child: PrimaryButton(
                  text: 'Vouch for Shop & Driver',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Thank you for your feedback!')),
                    );
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
