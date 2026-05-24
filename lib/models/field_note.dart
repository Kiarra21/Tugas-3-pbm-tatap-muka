import 'package:latlong2/latlong.dart';

class FieldNote {
  const FieldNote({
    required this.id,
    required this.title,
    required this.body,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String body;
  final String imagePath;
  final double latitude;
  final double longitude;
  final DateTime createdAt;

  LatLng get point => LatLng(latitude, longitude);

  Map<String, dynamic> toJson() {
    return {
      FieldNoteKeys.id: id,
      FieldNoteKeys.title: title,
      FieldNoteKeys.body: body,
      FieldNoteKeys.imagePath: imagePath,
      FieldNoteKeys.latitude: latitude,
      FieldNoteKeys.longitude: longitude,
      FieldNoteKeys.createdAt: createdAt.toIso8601String(),
    };
  }

  factory FieldNote.fromJson(Map<String, dynamic> json) {
    return FieldNote(
      id: json[FieldNoteKeys.id] as String,
      title: json[FieldNoteKeys.title] as String,
      body: json[FieldNoteKeys.body] as String,
      imagePath: json[FieldNoteKeys.imagePath] as String,
      latitude: (json[FieldNoteKeys.latitude] as num).toDouble(),
      longitude: (json[FieldNoteKeys.longitude] as num).toDouble(),
      createdAt: DateTime.parse(json[FieldNoteKeys.createdAt] as String),
    );
  }
}

class FieldNoteKeys {
  static const id = 'id';
  static const title = 'title';
  static const body = 'body';
  static const imagePath = 'imagePath';
  static const latitude = 'latitude';
  static const longitude = 'longitude';
  static const createdAt = 'createdAt';
}
