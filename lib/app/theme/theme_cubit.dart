import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Controls light/dark/system theme preference.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit([super.initialMode = ThemeMode.light]);

  void setThemeMode(ThemeMode mode) => emit(mode);
}
