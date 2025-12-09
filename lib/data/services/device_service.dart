import 'package:get_storage/get_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceService {
  static final GetStorage _storage = GetStorage();
  static const String _key = "device_id";

  static String getDeviceId() {
    if (_storage.hasData(_key)) {
      return _storage.read(_key);
    }
    final id = const Uuid().v4();
    _storage.write(_key, id);
    return id;
  }
}
