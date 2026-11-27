import 'package:flutter/material.dart';

abstract class AppColors {
  Brightness get brightness;
  Color get maincolor;
  Color get disablecolor;
  Color get maintextcolor;
  Color get seconderyTextcolor;
  Color get backgroundcolor;
  Color get inputscolor;
  Color get strokecolor;
  Color get errorcolor;
}

class LightAppColors extends AppColors {
  @override
  Color get backgroundcolor => const Color(0xFFF4F7FF);

  @override
  Color get disablecolor => const Color(0xFFB9B9B9);

  @override
  Color get errorcolor => const Color(0xFFFF3232);

  @override
  Color get inputscolor => const Color(0xFFFFFFFF);

  @override
  Color get maincolor => const Color(0xFF0E3A99);

  @override
  Color get maintextcolor => const Color(0xFF1C1C1C);

  @override
  Color get seconderyTextcolor => const Color(0xFF686868);

  @override
  Color get strokecolor => const Color(0xFFF0F0F0);

  @override
  
  Brightness get brightness => Brightness.light;
}

class DarkAppColors extends AppColors {
  @override
  Color get backgroundcolor => const Color(0xFF000F30);

  @override
  Color get disablecolor => const Color(0xFFB9B9B9);

  @override
  Color get errorcolor => const Color(0xFFFF3232);

  @override
  Color get inputscolor => const Color(0xFF001440);

  @override
  Color get maincolor => const Color(0xFF457AED);

  @override
  Color get maintextcolor => const Color(0xFFFFFFFF);

  @override
  Color get seconderyTextcolor => const Color(0xFFD6D6D6);

  @override
  Color get strokecolor => const Color(0xFF002D8F);

  @override
  
  Brightness get brightness => Brightness.dark;
}
