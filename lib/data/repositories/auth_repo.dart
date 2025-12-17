import 'package:dio/dio.dart';
import 'package:shrara_app/core/constants/app_client.dart';
import 'package:shrara_app/core/constants/app_config.dart';

class AuthRepo {
  final ApiClient apiClient;
  AuthRepo(this.apiClient);
  Future<Response> getGoals() async {
    return apiClient.getData(AppConfig.getGols);
  }

  Future<Response> register(Map<String, dynamic> body) async {
    return apiClient.postData(AppConfig.register, body);
  }

  Future<Response> getLevels(String userId) async {
    return apiClient.getData('${AppConfig.getLevels}/$userId');
  }

  Future<Response> getQuestions(String userId, int lessonId) async {
    return apiClient.getData('${AppConfig.getQuestions}/$lessonId/$userId');
  }

  Future<Response> getReviewQuestions(String userId, int lessonId) async {
    return apiClient.getData(
      '${AppConfig.getReviewQuestions}/$lessonId/$userId',
    );
  }

  Future<Response> getUserProfile(String userId) async {
    return apiClient.getData('${AppConfig.usersDashboard}/$userId');
  }

  Future<Response> submitAnswers(
    String userId,
    String sessionId,
    List<Map<String, dynamic>> body,
  ) async {
    return apiClient.postData(
      '${AppConfig.submitAnswers}/$userId/$sessionId',
      body,
    );
  }

  Future<Response> submitReviewAnswers(
    String userId,
    String sessionId,
    List<Map<String, dynamic>> body,
  ) async {
    return apiClient.postData(
      '${AppConfig.submitReviewAnswers}/$userId/$sessionId',
      body,
    );
  }

  Future<Response> fetchQuestionDetails(int questionId) async {
    return apiClient.getData('${AppConfig.fetchQuestionDetails}/$questionId');
  }
}
