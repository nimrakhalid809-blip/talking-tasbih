import 'package:hive/hive.dart';
import '../models/models.dart';

/// Service for managing local storage and persistence
/// Uses Hive for NoSQL database operations
class StorageService {
  static final StorageService _instance = StorageService._internal();

  late Box<ZikrModel> _zikrBox;
  late Box<SettingsModel> _settingsBox;

  factory StorageService() {
    return _instance;
  }

  StorageService._internal();

  /// Initialize storage boxes
  Future<void> initialize() async {
    _zikrBox = await Hive.openBox<ZikrModel>('zikrs');
    _settingsBox = await Hive.openBox<SettingsModel>('settings');
  }

  /// Get all Zikrs
  List<ZikrModel> getAllZikrs() {
    return _zikrBox.values.toList();
  }

  /// Get settings
  SettingsModel? getSettings() {
    return _settingsBox.get('default');
  }

  /// Save settings
  Future<void> saveSettings(SettingsModel settings) async {
    await _settingsBox.put('default', settings);
  }
}
