import 'package:material_ui/material_ui.dart';

/// Rounded text field with its label sitting on the border.
class OutlinedFieldWidget extends StatelessWidget {
  const OutlinedFieldWidget({
    super.key,
    required this.label,
    required this.initialValue,
    this.suffixIcon,
    this.maxLines = 1,
  });

  final String label;
  final String initialValue;
  final Widget? suffixIcon;

  /// Use null to let the field grow with its text.
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;

    return TextFormField(
      initialValue: initialValue,
      maxLines: maxLines,
      style: const TextStyle(fontSize: 13),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: primary, fontWeight: FontWeight.w600),
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        suffixIcon: suffixIcon,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: primary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: primary, width: 2),
        ),
      ),
    );
  }
}
