import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

Color getBadgeColor(String type) {
  switch (type) {
    case "خاص":
      return AppColors.primaryDark;
    case "حكومي":
      return AppColors.primary;
    case "أهلي":
      return Colors.transparent;
    default:
      return AppColors.primaryDark;
  }
}

Color getBadgeTextColor(String type) {
  switch (type) {
    case "خاص":
      return Colors.white;
    case "حكومي":
      return AppColors.primaryDark;
    case "أهلي":
      return AppColors.primaryDark;
    default:
      return Colors.white;
  }
}