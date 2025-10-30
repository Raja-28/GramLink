import 'package:flutter/material.dart';
import '../../../widgets/primary_button.dart';

/// A dedicated screen with a form for creating a new "service offer" listing.
class CreateServiceOfferScreen extends StatefulWidget {
  const CreateServiceOfferScreen({super.key});

  @override
  State<CreateServiceOfferScreen> createState() => _CreateServiceOfferScreenState();
}

class _CreateServiceOfferScreenState extends State<CreateServiceOfferScreen> {
  final _formKey = GlobalKey<FormState>();
  // Controllers for each text field
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _pricingController = TextEditingController();

  // State variable for the dropdown
  String? _selectedCategory;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _pricingController.dispose();
    super.dispose();
  }

  Future<void> _publishService() async {
    // First, validate the form.
    if (_formKey.currentState!.validate()) {
      setState(() { _isLoading = true; });

      // --- TODO: BACKEND LOGIC ---
      // 1. Save the service details (title, desc, pricing, category) to Firestore.
      // 2. This is simpler as it likely doesn't require image uploads.
      print('Publishing service...');
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Service published successfully!')),
      );
      // Pop twice to close the form and the launcher screen
      Navigator.of(context).pop();
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Service Offer'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- FORM FIELDS ---
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Service Title (e.g., "Plumbing Repairs")'),
                validator: (value) => value!.isEmpty ? 'Please enter a title' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Describe your service'),
                maxLines: 4,
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                hint: const Text('Category'),
                items: ['Repairs', 'Tutoring', 'Tailoring', 'Manual Labor', 'Other']
                    .map((label) => DropdownMenuItem(
                  value: label,
                  child: Text(label),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                validator: (value) => value == null ? 'Select a category' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pricingController,
                decoration: const InputDecoration(labelText: 'Pricing (e.g., "₹500 per hour", "₹200 per item")'),
                validator: (value) => value!.isEmpty ? 'Please describe your pricing' : null,
              ),
              const SizedBox(height: 32),
              // --- ACTION BUTTON ---
              PrimaryButton(
                text: _isLoading ? 'Publishing...' : 'Publish Service',
                onPressed: _isLoading ? () {} : _publishService,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
