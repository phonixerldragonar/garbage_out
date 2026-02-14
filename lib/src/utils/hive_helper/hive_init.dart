import 'package:hive_ce_flutter/adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'hive_init.g.dart';

@riverpod
Future<void> hiveInit(ref) async {
  await Hive.initFlutter();
}

@riverpod
Future<Box> resetTokenHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('resetTokenBox');
}

@riverpod
Future<Box> emailHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('emailHiveBox');
}

@riverpod
Future<Box> createNewTokenHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('createNewTokenHiveBox');
}

@riverpod
Future<Box> userRoleHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('userRoleBox');
}

@riverpod
Future<Box> otpTokenHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('otpTokenHiveBox');
}

@riverpod
Future<Box> userIdHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('userIdHiveBox');
}

@riverpod
Future<Box> recommendedClientHiveBox (ref) async {
  await ref.read(hiveInitProvider.future);
  return await Hive.openBox('clientListBox');
}


