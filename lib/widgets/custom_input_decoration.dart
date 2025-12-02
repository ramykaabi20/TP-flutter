import 'package:flutter/material.dart';

class CustomInputDecoration {
  static InputDecoration decoration(
    String label,
    String hintText,
    Icon icon,
  ) {
    return InputDecoration(
      label: Text(label),
      hintText: hintText,
      prefixIcon: icon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

