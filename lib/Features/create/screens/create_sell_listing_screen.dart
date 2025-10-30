import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../widgets/primary_button.dart';

/// A dedicated screen with a form for creating a new "for sale" listing.
class CreateSellListingScreen extends StatefulWidget {
  const CreateSellListingScreen({super.key});

  @override
  State<CreateSellListingScreen> createState() => _CreateSellListingScreenState();
}

class _CreateSellListingScreenState extends State<CreateSellListingScreen> {
  final _formKey = GlobalKey<FormState>();
  // Controllers for each text field
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();

  // State variables for the dropdown and image picker
  String? _selectedCategory;
  final List<Uint8List> _productImageData = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 50);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _productImageData.add(bytes);
      });
    }
  }

  void _removeImage(int index) {
    setState(() {
      _productImageData.removeAt(index);
    });
  }

  Future<void> _publishListing() async {
    // First, validate the form.
    if (_formKey.currentState!.validate()) {
      if (_productImageData.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one photo')),
        );
        return;
      }

      setState(() { _isLoading = true; });

      // --- TODO: BACKEND LOGIC ---
      // 1. Upload each image in _productImageData to Firebase Storage.
      // 2. Get the download URLs for each image.
      // 3. Save the listing details (name, desc, price, category, URLs) to Firestore.
      print('Publishing listing...');
      await Future.delayed(const Duration(seconds: 2));

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Listing published successfully!')),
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
        title: const Text('New Sell Listing'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- PRODUCT PHOTOS SECTION ---
              _buildPhotoPicker(),
              const SizedBox(height: 24),
              // --- FORM FIELDS ---
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Product Name'),
                validator: (value) => value!.isEmpty ? 'Please enter a name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (value) => value!.isEmpty ? 'Please enter a description' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _priceController,
                      decoration: const InputDecoration(labelText: 'Price', prefixText: '₹ '),
                      keyboardType: TextInputType.number,
                      validator: (value) => value!.isEmpty ? 'Enter price' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _selectedCategory,
                      hint: const Text('Category'),
                      items: ['Vegetables', 'Grains', 'Livestock', 'Crafts']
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
                      validator: (value) => value == null ? 'Select category' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // --- ACTION BUTTON ---
              PrimaryButton(
                text: _isLoading ? 'Publishing...' : 'Publish Listing',
                onPressed: _isLoading ? () {} : _publishListing,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A helper widget for the image picker UI.
  Widget _buildPhotoPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add Photos', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _productImageData.length + 1, // +1 for the add button
            itemBuilder: (context, index) {
              if (index == _productImageData.length) {
                // The "Add Photo" button
                return GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 100,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.add_a_photo_outlined, size: 40),
                  ),
                );
              }
              // Display the picked image with a remove button
              return Stack(
                children: [
                  Container(
                    width: 100,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(
                        image: MemoryImage(_productImageData[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -4,
                    right: 4,
                    child: IconButton(
                      icon: const CircleAvatar(
                        backgroundColor: Colors.black54,
                        radius: 12,
                        child: Icon(Icons.close, color: Colors.white, size: 14),
                      ),
                      onPressed: () => _removeImage(index),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
