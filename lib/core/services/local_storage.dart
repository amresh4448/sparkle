import 'package:get_storage/get_storage.dart';

class AppStorageService {
  final GetStorage _box = GetStorage();

  static const String tokenKey = "token";
  static const String _onboardingKey = 'onboarding_shown';
  static const String userId = 'userID';
  static const String showFlagKey = 'showFlag';

  void saveToken(String token) {
    _box.write(tokenKey, token);
  }

  String? getToken() {
    return _box.read<String>(tokenKey);
  }

  bool hasToken() {
    return _box.hasData(tokenKey);
  }

  void clearToken() {
    _box.remove(tokenKey);
    _box.remove(userId);
    // _box.remove(showFlagKey);
  }

  Future<void> setOnboardingShown(bool shown) async {
    await _box.write(_onboardingKey, shown);
  }

  bool get isOnboardingShown => _box.read(_onboardingKey) ?? false;

  void writeUserID(String userID) {
    _box.write(userId, userID);
  }

  String? getUsrID() {
    return _box.read<String>(userId);
  }

  bool readShowFlag() {
    return _box.read(showFlagKey) ?? true;
  }

  void writeShowFlag(bool value) {
    _box.write(showFlagKey, value);
  }
}
