import 'package:flutter/material.dart';
import '../../config/app_colors.dart';

class CustomDropdown<T> extends StatelessWidget {
  final T? value;
  final String? hint;
  final List<DropdownMenuItem<T>> items;
  final Function(T?)? onChanged;
  final String? Function(T?)? validator;
  final bool enabled;

  const CustomDropdown({
    super.key,
    this.value,
    this.hint,
    required this.items,
    this.onChanged,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.background,
      ),
      child: DropdownButtonFormField<T>(
        value: value,
        hint: hint != null
            ? Text(hint!, style: const TextStyle(color: AppColors.textWhite))
            : null,
        isExpanded: true,
        style: const TextStyle(color: AppColors.primary),
        icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        items: items,
        onChanged: enabled ? onChanged : null,
        validator: validator,
      ),
    );
  }
}
