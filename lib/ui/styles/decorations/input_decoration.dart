import 'package:flutter/material.dart';

InputDecoration buildInputDecoration({
  required String label,
  bool isDense = true,
}) => InputDecoration(
  labelText: label,
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  isDense: isDense,
);
