import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:eat_kitchen/api/api_client.dart';
import 'package:eat_kitchen/features/language/domain/repositories/language_repository_interface.dart';
import 'package:eat_kitchen/util/app_constants.dart';

class LanguageRepository implements LanguageRepositoryInterface {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;
  LanguageRepository(
      {required this.apiClient, required this.sharedPreferences});

  @override
  void updateHeader(Locale locale) {
    apiClient.updateHeader(
        sharedPreferences.getString(AppConstants.token), locale.languageCode);
  }

  @override
  Locale getLocaleFromSharedPref() {
    return Locale(
        sharedPreferences.getString(AppConstants.languageCode) ??
            AppConstants.languages[0].languageCode!,
        sharedPreferences.getString(AppConstants.countryCode) ??
            AppConstants.languages[0].countryCode);
  }

  @override
  void saveLanguage(Locale locale) {
    sharedPreferences.setString(AppConstants.languageCode, locale.languageCode);
    sharedPreferences.setString(AppConstants.countryCode, locale.countryCode!);
  }

  @override
  Future add(value) {
    //  implement add
    throw UnimplementedError();
  }

  @override
  Future delete({int? id}) {
    //  implement delete
    throw UnimplementedError();
  }

  @override
  Future get(int id) {
    //  implement get
    throw UnimplementedError();
  }

  @override
  Future getList() {
    //  implement getList
    throw UnimplementedError();
  }

  @override
  Future update(Map<String, dynamic> body) {
    //  implement update
    throw UnimplementedError();
  }
}
