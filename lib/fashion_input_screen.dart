import 'package:flutter/material.dart';
import 'fashion_item_model.dart';

class FashionInputScreen extends StatefulWidget {
  const FashionInputScreen({super.key});

  @override
  State<FashionInputScreen> createState() => _FashionInputScreenState();
}

class _FashionInputScreenState extends State<FashionInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Fashion Input Screen"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(_nameController, "Product Name"),
              const SizedBox(height: 15),
              _buildTextField(_categoryController, "Category (e.g. Dress, Shoes)"),
              const SizedBox(height: 15),
              _buildTextField(_priceController, "Price", isNumber: true),
              const SizedBox(height: 15),
              _buildTextField(_descController, "Description", maxLines: 3),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final item = FashionItem(
                      name: _nameController.text,
                      category: _categoryController.text,
                      price: double.parse(_priceController.text),
                      description: _descController.text,
                    );
                    Navigator.pushNamed(context, '/details', arguments: item);
                  }
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool isNumber = false, int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Enter $label";
        if (isNumber && double.tryParse(value) == null) {
          return "Enter a valid number";
        }
        return null;
      },
    );
  }
}
