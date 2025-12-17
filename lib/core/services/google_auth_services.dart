import 'dart:convert';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shrara_app/core/constants/app_client.dart';
import 'package:shrara_app/core/constants/app_config.dart';

import '../constants/app_routes.dart';

class GoogleAuthService {
  final ApiClient apiClient;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
    clientId:
        '171548678956-g5lek8slnv96d9vv51opeqbn2oj9bu0g.apps.googleusercontent.com',
  );

  GoogleAuthService(this.apiClient);

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();

      if (account == null) {
        print("User canceled login.");
        return;
      }

      final GoogleSignInAuthentication auth = await account.authentication;

      final String? idToken = auth.idToken;

      print("Google ID Token: $idToken");

      if (idToken != null) {
        await sendTokenToServer(idToken);
      }
    } catch (e) {
      print("Google Sign-In Error: $e");
    }
  }

  Future<void> sendTokenToServer(String idToken) async {
    final response = await apiClient.postData(
      AppConfig.logingoogle,
      jsonEncode({"idToken": idToken}),
    );

    // print("Server Response: ${response.body}");

    if (response.statusCode == 200) {
      Get.offAllNamed(AppRoutes.mainPage);
      print("Login successful ✔");
    } else {
      print("Login failed ❌");
    }
  }
}
