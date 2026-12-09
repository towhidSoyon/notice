import 'package:flutter/material.dart';

abstract final class LocaleConstants {
  static const String path = 'assets/translations';
  static const Locale en = Locale('en');
  static const Locale bn = Locale('bn');
  static const List<Locale> supportedLocales = [en, bn];
  static const Locale fallbackLocale = en;
}
