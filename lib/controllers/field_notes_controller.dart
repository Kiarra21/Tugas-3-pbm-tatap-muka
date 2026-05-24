import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_text.dart';
import '../models/field_note.dart';
import '../repositories/field_note_repository.dart';

class FieldNotesController extends ChangeNotifier {
  FieldNotesController({FieldNoteRepository? repository, ImagePicker? picker})
    : _repository = repository ?? FieldNoteRepository(),
      _picker = picker ?? ImagePicker();

  final FieldNoteRepository _repository;
  final ImagePicker _picker;

  List<FieldNote> _notes = [];
  XFile? _photo;
  Position? _position;
  bool _loading = true;
  bool _busy = false;
  String? _status;

  List<FieldNote> get notes => List.unmodifiable(_notes);
  XFile? get photo => _photo;
  Position? get position => _position;
  bool get loading => _loading;
  bool get busy => _busy;
  String? get status => _status;

  Future<void> loadNotes() async {
    _notes = await _repository.load();
    _loading = false;
    notifyListeners();
  }

  Future<void> takePhoto() async {
    final photo = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 82,
      maxWidth: 1800,
    );

    if (photo == null) {
      _setStatus(AppText.cameraCanceled);
      return;
    }

    _photo = photo;
    notifyListeners();
    await captureLocation();
  }

  Future<void> captureLocation() async {
    _busy = true;
    _status = null;
    notifyListeners();

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _finishBusy(AppText.locationDisabled);
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      _finishBusy(AppText.permissionDenied);
      return;
    }

    if (permission == LocationPermission.deniedForever) {
      _finishBusy(AppText.permissionDeniedForever);
      return;
    }

    _position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
    _busy = false;
    notifyListeners();
  }

  Future<void> saveNote({required String title, required String body}) async {
    final photo = _photo;
    final position = _position;
    if (photo == null || position == null) {
      _setStatus(AppText.saveIncomplete);
      return;
    }

    _busy = true;
    notifyListeners();

    final now = DateTime.now();
    final imagePath = await _repository.saveImage(photo.path, now);
    final cleanTitle = title.trim();
    final note = FieldNote(
      id: now.microsecondsSinceEpoch.toString(),
      title: cleanTitle.isEmpty ? AppText.appName : cleanTitle,
      body: body.trim(),
      imagePath: imagePath,
      latitude: position.latitude,
      longitude: position.longitude,
      createdAt: now,
    );

    _notes = [note, ..._notes];
    await _repository.save(_notes);

    _photo = null;
    _position = null;
    _busy = false;
    _setStatus(AppText.saved);
  }

  Future<void> deleteNote(FieldNote note) async {
    _notes = _notes.where((item) => item.id != note.id).toList();
    await _repository.save(_notes);
    await _repository.deleteImage(note.imagePath);
    _setStatus(AppText.deleted);
  }

  void clearStatus() {
    _status = null;
    notifyListeners();
  }

  void _finishBusy(String message) {
    _busy = false;
    _status = message;
    notifyListeners();
  }

  void _setStatus(String message) {
    _status = message;
    notifyListeners();
  }
}
