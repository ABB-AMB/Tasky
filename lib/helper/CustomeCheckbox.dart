import 'package:flutter/material.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({super.key, this.value, required this.onChanged});

  final value;
  final Function(bool? value) onChanged;

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      activeColor: Color(0xff15B86C),
      checkColor: Colors.white,
      value: value,
      onChanged: (bool? value ) => onChanged(value),
    );
  }
}
