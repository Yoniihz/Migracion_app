import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/person.dart';

class StorageService {
  static const String _key = 'person_list';

  Future<void> savePerson(Person person) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList = prefs.getStringList(_key) ?? [];
    jsonList.add(jsonEncode(person.toJson()));
    await prefs.setStringList(_key, jsonList);
  }

  Future<List<Person>> loadPersons() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList = prefs.getStringList(_key) ?? [];
    return jsonList.map((e) => Person.fromJson(jsonDecode(e))).toList();
  }

  Future<void> deleteAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
