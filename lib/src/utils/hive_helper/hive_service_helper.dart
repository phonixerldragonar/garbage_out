import 'package:flutter/cupertino.dart';
import 'package:hive_ce/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'hive_service_helper.g.dart';

class HiveServiceHelper {
  HiveServiceHelper(this.ref);

  final Ref ref;

  Future<void> writeValue({
    required String key,
    required String value,
    required Box box,
  }) async {
    await box.put(key, value);
    debugPrint('✔️ Wrote $key → $value to box: ${box.name}');
  }

  Future<void> addValue({required List value, required Box box}) async {
    await box.addAll(value);
    debugPrint('✔️ Add ${value.length} List to box: ${box.name}');
  }

  Future<void> addNormalValue<T>({required List<T> value, required Box box}) async {
    for (var i = 0; i < value.length; i++) {
      await box.put(i, value[i]);
    }
    debugPrint('✔️ Stored ${value.length} items in box: ${box.name}');
  }


  Future<String?> readValue({required String key, required Box box}) async {
    final value = box.get(key);
    debugPrint('📥 Read $key → $value from box: ${box.name}');
    return value;
  }

  Future<bool> containsKey({required String key, required Box box}) async {
    final exists = box.containsKey(key);
    debugPrint('🔍 Key "$key" exists in box ${box.name}? $exists');
    return exists;
  }

  Future<void> removeValue({required String key, required Box box}) async {
    await box.delete(key);
    debugPrint('🗑️ Removed key "$key" from box: ${box.name}');
  }

  Future<void> clearValues({required Box box}) async {
    await box.clear();
    debugPrint('🧹 Cleared all values in box: ${box.name}');
  }

  Future<void> closeAllBoxes() async {
    await Hive.close(); // Closes all opened boxes
  }
}

@riverpod
HiveServiceHelper hiveServiceHelper(ref) => HiveServiceHelper(ref);
