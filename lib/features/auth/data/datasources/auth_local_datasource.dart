import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authLocalDataSourceProvider = Provider<AuthLocalDataSource>((ref) => AuthLocalDataSource());

class AuthLocalDataSource {
  static const String boxName = 'auth';
  static const String isLoggedInKey = 'isLoggedIn';

  Future<void> init() async => await Hive.openBox(boxName);

  Future<bool> isLoggedIn() async {
    final box = Hive.box(boxName);
    return box.get(isLoggedInKey, defaultValue: false) as bool;
  }

  Future<void> login() async {
    final box = Hive.box(boxName);
    await box.put(isLoggedInKey, true);
  }

  Future<void> logout() async {
    final box = Hive.box(boxName);
    await box.put(isLoggedInKey, false);
  }
}