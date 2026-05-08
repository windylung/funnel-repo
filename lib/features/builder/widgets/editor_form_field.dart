// EditorFormField — 에디터 공용 입력 필드
// 라벨 · TextField · 에러 메시지(있으면) 한 묶음

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';

class EditorFormField extends StatelessWidget {
  const EditorFormField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.errorText,
    this.maxLength,
    this.keyboardType,
    this.maxLines = 1,
    this.autofocus = false,
    this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? errorText;
  final int? maxLength;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool autofocus;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.eyebrow(AppColors.fg2)),
        const SizedBox(height: AppTokens.s2),
        Container(
          decoration: BoxDecoration(
            color: AppColors.fgA08,
            borderRadius: AppTokens.brMd,
            border: Border.all(
              color: hasError ? AppColors.danger : AppColors.fgA12,
              width: 1,
            ),
          ),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            autofocus: autofocus,
            maxLength: maxLength,
            maxLines: maxLines,
            keyboardType: keyboardType,
            style: AppTypography.body(AppColors.fg),
            cursorColor: AppColors.accent,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: AppTypography.body(AppColors.fg3),
              border: InputBorder.none,
              counterText: '',
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppTokens.s4,
                vertical: AppTokens.s3,
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: AppTokens.s1),
          Text(errorText!, style: AppTypography.caption(AppColors.danger)),
        ],
      ],
    );
  }
}
