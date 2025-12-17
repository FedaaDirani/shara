import 'dart:convert';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:shrara_app/core/constants/app_client.dart';
import 'package:shrara_app/core/constants/app_config.dart';

class AppleAuthService {
  final ApiClient apiClient;

  AppleAuthService(this.apiClient);

  Future<void> signInWithApple() async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final idToken = credential.identityToken;

      print("APPLE ID TOKEN => $idToken");

      if (idToken != null) {
        await sendTokenToServer(idToken);
      } else {
        print("Apple did not return ID token");
      }
    } catch (e) {
      print("Apple Sign-In Error: $e");
    }
  }

  Future<void> sendTokenToServer(String idToken) async {
    final response = await apiClient.postData(
      AppConfig.loginApple,
      jsonEncode({"idToken": idToken}),
    );

    // print("SERVER RESPONSE => ${response.body}");

    if (response.statusCode == 200) {
      print("Apple Login Successful ");
    } else {
      print("Apple Login Failed ");
    }
  }
}
