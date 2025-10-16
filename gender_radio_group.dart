import 'package:flutter/material.dart';

class GenderRadioGroup extends StatelessWidget {
  final String selectedGender;
  final Function(String) onChanged;

  const GenderRadioGroup({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Gender',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        RadioListTile<String>(
          title: const Text('Male'),
          value: 'Male',
          groupValue: selectedGender,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Female'),
          value: 'Female',
          groupValue: selectedGender,
          onChanged: (value) => onChanged(value!),
        ),
      ],
    );
  }
}
