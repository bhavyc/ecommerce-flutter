import 'package:flutter/foundation.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/endpoints.dart';
import '../../../core/network/storage.dart';
import 'package:dio/dio.dart';
class AuthProvider extends ChangeNotifier {
  final ApiClient api;
  bool loading = false;
  Map<String, dynamic>? user;

  AuthProvider(this.api);

  Future<void> register({
    required String name,
    required String email,
    required String password,
    String? referralCode,
  }) async {
    loading = true;
    notifyListeners();

    try {
      final res = await api.dio.post(
        Endpoints.register,
        data: {
          "name": name.trim(),
          "email": email.trim(),
          "password": password,
          if ((referralCode ?? "").trim().isNotEmpty)
            "referralCode": referralCode!.trim(),
        },
      );

      final data = res.data;
      if (data is! Map) throw Exception("Invalid server response");

      // ✅ backend success flag
      if (data["success"] != true) {
        throw Exception((data["message"] ?? "Registration failed").toString());
      }

      final token = (data["token"] ?? "").toString().trim();
      if (token.isEmpty) throw Exception("Token missing from server response");

      await SecureStore.saveToken(token);

      final u = data["user"];
      if (u is Map) {
        user = Map<String, dynamic>.from(u);
      } else {
        user = null; // safe
      }
    } catch (e) {
  // ✅ DioException ka error string
  if (e is DioException) {
    final msg = (e.error ?? "Request failed").toString();
    throw Exception(msg);
  }
  throw Exception(e.toString());
}
 finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    loading = true;
    notifyListeners();

    try {
      final res = await api.dio.post(
        Endpoints.login,
        data: {"email": email.trim(), "password": password},
      );

      final data = res.data;
      if (data is! Map) throw Exception("Invalid server response");

      if (data["success"] != true) {
        throw Exception((data["message"] ?? "Login failed").toString());
      }

      final token = (data["token"] ?? "").toString().trim();
      if (token.isEmpty) throw Exception("Token missing from server response");

      await SecureStore.saveToken(token);

      final u = data["user"];
      if (u is Map) {
        user = Map<String, dynamic>.from(u);
      } else {
        user = null;
      }
    } catch (e) {
  // ✅ DioException ka error string
  if (e is DioException) {
    final msg = (e.error ?? "Request failed").toString();
    throw Exception(msg);
  }
  throw Exception(e.toString());
}
 finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await SecureStore.clear();
    user = null;
    notifyListeners();
  }
}
