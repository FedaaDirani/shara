import 'dart:convert';

import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:shrara_app/core/constants/app_client.dart';
import 'package:shrara_app/core/constants/app_config.dart';

class FacebookAuthService {
  final ApiClient apiClient;

  FacebookAuthService(this.apiClient);

  Future<void> signInWithFacebook() async {
    try {
      // Trigger sign-in
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken!.token;

        print("FACEBOOK ACCESS TOKEN => $accessToken");

        await sendTokenToServer(accessToken);
      } else {
        print("Login failed: ${result.status}");
      }
    } catch (e) {
      print("Facebook Login Error: $e");
    }
  }

  Future<void> sendTokenToServer(String accessToken) async {
    final response = await apiClient.postData(
      AppConfig.loginFacebook,
      jsonEncode({"accessToken": accessToken}),
    );

    // print("SERVER RESPONSE => ${response.body}");

    if (response.statusCode == 200) {
      print("Facebook login successful ✔");
    } else {
      print("Facebook login failed ❌");
    }
  }
}
