import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_text.dart';
import '../models/field_note.dart';

class FieldNoteRepository {
  Future<List<FieldNote>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppText.storageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    final rows = jsonDecode(raw) as List<dynamic>;
    return rows
        .map((row) => FieldNote.fromJson(row as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<FieldNote> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(notes.map((note) => note.toJson()).toList());
    await prefs.setString(AppText.storageKey, raw);
  }

  Future<String> saveImage(String sourcePath, DateTime createdAt) async {
    final directory = await getApplicationDocumentsDirectory();
    final extension = p.extension(sourcePath);
    final imageName = '${createdAt.microsecondsSinceEpoch}$extension';
    final savedImage = await File(
      sourcePath,
    ).copy(p.join(directory.path, imageName));
    return savedImage.path;
  }

  Future<void> deleteImage(String imagePath) async {
    final file = File(imagePath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
