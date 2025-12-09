import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const _keyToken = 'token';
  static const _keyIsLoggedIn = 'is_logged_in';
  static const _keyDriverId = 'driver_id';
  static const _keyOrderId = 'order_id'; // ⭐ NEW
  static const _keycurrentOrder= 'current_order';
  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  // 🔹 In-memory cache
  static String? _cachedToken;
  static String? _cachedDriverId;
  static String? _cachedOrderId; // ⭐ NEW
static String? _cachedCurrentOrder;
  /// ✅ Save token + userId
  static Future<void> saveSession({
    required String token,
    required String userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyToken, token);
    await prefs.setString(_keyDriverId, userId);

    await _secureStorage.write(key: _keyToken, value: token);
    await _secureStorage.write(key: _keyDriverId, value: userId);

    _cachedToken = token;
    _cachedDriverId = userId;
  }

  /// ⭐ NEW: Save Order ID
  static Future<void> saveOrderId(String orderId) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_keyOrderId, orderId);
    await _secureStorage.write(key: _keyOrderId, value: orderId);

    _cachedOrderId = orderId;
  }

  /// ⭐ NEW: Get Order ID instantly
  static String? getOrderId() => _cachedOrderId;
  static Future<void> saveCurrentOrder(String currentOrder) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_keycurrentOrder, currentOrder);
    await _secureStorage.write(key: _keycurrentOrder, value: currentOrder);


    _cachedCurrentOrder = currentOrder;
  }

  /// ⭐ NEW: Get Order ID instantly
  static String? getcurrentOrder() => _cachedCurrentOrder;
  /// Load session at app start
  static Future<void> initSession() async {
    _cachedToken = await _secureStorage.read(key: _keyToken);
    _cachedDriverId = await _secureStorage.read(key: _keyDriverId);
    _cachedOrderId = await _secureStorage.read(key: _keyOrderId);
    _cachedCurrentOrder = await _secureStorage.read(key: _keycurrentOrder);
    final prefs = await SharedPreferences.getInstance();

    _cachedDriverId = prefs.getString(_keyDriverId);
    _cachedOrderId = prefs.getString(_keyOrderId);
    _cachedCurrentOrder = prefs.getString(_keycurrentOrder);

    if (_cachedToken == null) {
      _cachedToken = prefs.getString(_keyToken);
    }
  }

  /// Get token
  static String? getToken() => _cachedToken;

  /// Get driverId
  static String? getUserIdId() => _cachedDriverId;

  /// Check login state
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  /// Clear session data
  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    await _secureStorage.deleteAll();

    _cachedToken = null;
    _cachedDriverId = null;
    _cachedOrderId = null; // ⭐ Clear orderId
  }
}
