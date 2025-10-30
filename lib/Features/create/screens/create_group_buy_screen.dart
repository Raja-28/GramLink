import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../widgets/primary_button.dart';

/// A dedicated screen with a form for creating a new "group buy" initiative.
class CreateGroupBuyScreen extends StatefulWidget {
  const CreateGroupBuyScreen({super.key});

  @override
  State<CreateGroupBuyScreen> createState() => _CreateGroupBuyScreenState();
}

class _CreateGroupBuyScreenState extends State<CreateGroupBuyScreen> {
  final _formKey = GlobalKey<FormState>();
  // Controllers for each text field
  final _productNameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _targetPriceController = TextEditingController();
  final _minQuantityController = TextEditingController();

  // State variables for the image and date pickers
  Uint8List? _productImageData;
  DateTime? _closingDate;
  bool _isLoading = false;

  @override
  void dispose() {
    _productNameController.dispose();
    _descriptionController.dispose();
    _targetPriceController.dispose();
    _minQuantityController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _productImageData = bytes;
      });
    }
  }

  Future<void> _pickClosingDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (pickedDate != null) {
      setState(() {
        _closingDate = pickedDate;
      });
    }
  }

  Future<void> _publishGroupBuy() async {
    if (_formKey.currentState!.validate()) {
      if (_productImageData == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add a photo of the product')),
        );
        return;
      }
      setState(() { _isLoading = true; });

      // --- TODO: BACKEND LOGIC ---
      // 1. Upload product image to Firebase Storage.
      // 2. Save group buy details to Firestore (name, desc, price, min quantity, closing date, image URL).
      print('Publishing group buy...');
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Group buy published successfully!')),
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
        title: const Text('New Group Buy'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- PRODUCT PHOTO ---
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    image: _productImageData != null
                        ? DecorationImage(image: MemoryImage(_productImageData!), fit: BoxFit.cover)
                        : null,
                  ),
                  child: _productImageData == null
                      ? const Center(child: Icon(Icons.add_a_photo_outlined, size: 50))
                      : null,
                ),
              ),
              const SizedBox(height: 24),
              // --- FORM FIELDS ---
              TextFormField(
                controller: _productNameController,
                decoration: const InputDecoration(labelText: 'Product Name (e.g., "Bulk Rice")'),
                validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description & Supplier Details'),
                maxLines: 3,
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _targetPriceController,
                      decoration: const InputDecoration(labelText: 'Target Price', prefixText: '₹ '),
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? 'Enter price' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _minQuantityController,
                      decoration: const InputDecoration(labelText: 'Min. Quantity (kg, items)'),
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? 'Enter quantity' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // --- CLOSING DATE PICKER ---
              InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Closing Date (Optional)',
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                ),
                child: GestureDetector(
                  onTap: _pickClosingDate,
                  child: Text(
                    _closingDate == null
                        ? 'Select a date'
                    // A simple date formatting example
                        : '${_closingDate!.day}/${_closingDate!.month}/${_closingDate!.year}',
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // --- ACTION BUTTON ---
              PrimaryButton(
                text: _isLoading ? 'Publishing...' : 'Publish Group Buy',
                onPressed: _isLoading ? () {} : _publishGroupBuy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
