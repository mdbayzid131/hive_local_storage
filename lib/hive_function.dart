
import 'package:hive_flutter/hive_flutter.dart';

class HiveFunctions {
  // Box which will use to store the things
  static final userBox = Hive.box('User box');

  // Create or add single data in hive
  static void createUser(Map data) {
    userBox.add(data);
  }

  // Create or add multiple data in hive
  static void addAllUser(List data) {
    userBox.addAll(data);
  }

  // Get All data  stored in hive
  static List getAllUsers() {
    final data =
    userBox.keys.map((key) {
      final value = userBox.get(key);
      return {"key": key, "name": value["name"], "email": value['email']};
    }).toList();

    return data.reversed.toList();
  }

  // Get data for particular user in hive
  static Map getUser(int key) {
    return userBox.get(key);
  }

  // update data for particular user in hive
  static void updateUser(int key, Map data) {
    userBox.put(key, data);
  }

  // delete data for particular user in hive
  static Future<void> deleteUser(int key) {
    return userBox.delete(key);
  }

  // delete data for particular user in hive
  static Future<void> deleteAllUser(int key) {
    return userBox.deleteAll(userBox.keys);
  }
}