import 'package:flutter/material.dart';

extension Responsive on BuildContext {
  // جلب الطول والعرض الأساسيين
  double get height => MediaQuery.of(this).size.height;
  double get width => MediaQuery.of(this).size.width;

  // معرفة هل الشاشة بالطول أم بالعرض
  bool get isPortrait => MediaQuery.of(this).orientation == Orientation.portrait;

  // معرفة هل الجهاز تابلت أم هاتف (غالباً التابلت عرضه أكبر من 600 بكسل)
  bool get isTablet => MediaQuery.of(this).size.width >= 600;

  // دالة ذكية لحساب حجم الخط أو العنصر كنسبة مئوية من الشاشة
  // مثال للاستخدام: context.screenHeightPercentage(0.1) // يعطي 10% من طول الشاشة
  double screenHeightPercentage(double percentage) => height * percentage;
  double screenWidthPercentage(double percentage) => width * percentage;

  // دالة للمسافات العمودية (SizedBox)
  Widget verticalSpace(double percentage) => SizedBox(height: height * percentage);
  
  // دالة للمسافات الأفقية (SizedBox)
  Widget horizontalSpace(double percentage) => SizedBox(width: width * percentage);
}