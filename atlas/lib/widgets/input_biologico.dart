import 'package:flutter/material.dart';

class InputBiologico extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final TextEditingController controller; // Propiedad agregada

  const InputBiologico({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller, // Parámetro requerido
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller, // Vinculación con el controlador
      minLines: 10,
      maxLines: 12,
      maxLength: 1000,
      keyboardType: TextInputType.multiline,
      style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
        alignLabelWithHint: true,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Colors.green.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Colors.green.shade100),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(color: Colors.green.shade700, width: 2.5),
        ),
        counterStyle: TextStyle(
          color: Colors.green.shade900,
          fontWeight: FontWeight.w900,
          fontSize: 12,
        ),
      ),
    );
  }
}