import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocaleViewModel extends Notifier<Locale> {
  @override
  Locale build() {
    return const Locale('en'); // default language
  }

  void changeLocale(String languageCode) {
    state = Locale(languageCode);
  }
}

final localeProvider =
NotifierProvider<LocaleViewModel, Locale>(LocaleViewModel.new);

// final localeProvider =
// AsyncNotifierProvider<LocaleViewModel, Locale>(LocaleViewModel.new);
//
// class LocaleViewModel extends AsyncNotifier<Locale> {
//
//   @override
//   Future<Locale> build() async {
//     final prefs = await SharedPreferences.getInstance();
//
//     final savedLang = prefs.getString('locale');
//
//     return Locale(savedLang ?? 'en'); // default if none saved
//   }
//
//   Future<void> changeLocale(String languageCode) async {
//     final prefs = await SharedPreferences.getInstance();
//
//     await prefs.setString('locale', languageCode);
//
//     state = AsyncData(Locale(languageCode));
//   }
// }
