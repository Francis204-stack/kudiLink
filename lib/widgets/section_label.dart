import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

Widget sectionLabel(String text) {
  return Text(
    text,
    style: const TextStyle(
      color: AppColors.grey,
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.6,
    ),
  );
}