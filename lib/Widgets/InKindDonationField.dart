import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class InKindDonationField extends StatelessWidget {
  InKindDonationField(
      {required this.controller, required this.hint, required this.label});
  String label;
  String hint;
  TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          SizedBox(height: 8),
          TextFormField(
            controller: controller,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: hint,
              filled: true,
              fillColor: Colors.grey.shade100,
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'This field cannot be empty';
              }
              final number = int.tryParse(value.trim());
              if (number == null) {
                return 'Only numbers are allowed';
              }
              if (number < 1 || number > 500) {
                return 'Value must be between 1 and 500';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }
}
