import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({super.key, required this.controller, required this.hintText, required this.title, this.validator, this.maxLines});
  final TextEditingController controller ;
  final String hintText;
  final String title;
  final int? maxLines;
  final String? Function(String? value)? validator;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style:Theme.of(context).textTheme.titleMedium
        ),
        SizedBox(height: 8),
        TextFormField(
          validator: validator,
          maxLines: maxLines,
          controller: controller,
          decoration: InputDecoration(
            hintText:
            hintText,
            hintStyle: Theme.of(context).textTheme.titleLarge!.copyWith(decoration: TextDecoration.none)
          ),
        ),
      ],
    );
  }
}
