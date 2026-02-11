import 'package:flutter/material.dart';

class ToolNumberField extends StatelessWidget {
  const ToolNumberField({
    required this.controller,
    required this.label,
    super.key,
  });

  final TextEditingController controller;
  final String label;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      validator: (value) {
        final input = value?.trim() ?? '';
        if (input.isEmpty) return 'Required';
        if (double.tryParse(input) == null) return 'Invalid number';
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
