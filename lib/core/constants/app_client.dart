import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;
  // final SharedPreferences sharedPrefs;
  // late String _token;
  late Map<String, String> _headers;

  ApiClient({required String baseUrl})
    : dio = Dio(
        BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          headers: {
            'Content-Type': 'application/json',
            'accept': 'application/json',
          },
        ),
      ) {
    // _token = sharedPrefs.getString(AppConstants.TOKEN) ?? "";
    _headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      // 'Authorization': 'Bearer $_token',
    };
    dio.options.headers = _headers;
  }

  void updateHeaders(String token) {
    // _token = token;
    _headers = {
      'Content-Type': 'application/json',
      'accept': 'application/json',
      // 'Authorization': 'Bearer $token',
    };
    dio.options.headers = _headers;
  }

  Future<Response> getData(String uri) async {
    try {
      print('GET: ${dio.options.baseUrl}$uri');
      final response = await dio.get(uri);
      print('Response [${response.statusCode}]: ${response.data}');
      return response;
    } on DioException catch (e) {
      print('Dio error GET: ${e.message}');
      if (e.response != null) {
        print('Error status: ${e.response?.statusCode}');
        print('Error data: ${e.response?.data}');
      }
      rethrow;
    }
  }

  Future<Response> postData(String uri, dynamic body) async {
    try {
      print('POST: ${dio.options.baseUrl}$uri');
      print('Body: $body');

      final response = await dio.post(uri, data: body);
      print('Response status: ${response.statusCode}');
      print('Response data: ${response.data}');
      return response;
    } on DioException catch (e) {
      print('Dio error: ${e.message}');
      print('Response status: ${e.response?.statusCode}');
      print('Response data: ${e.response?.data}');
      return Response(
        requestOptions: e.requestOptions,
        statusCode: e.response?.statusCode ?? 1,
        data: e.response?.data,
        statusMessage: e.message,
      );
    }
  }
}
