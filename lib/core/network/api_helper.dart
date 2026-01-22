import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movie_explorer_app/core/config/app_config.dart';
import 'package:movie_explorer_app/core/utils/helper/app_logger.dart';

class ApiHelper {
  static Future<dynamic> get({
    required String endPoint,
    Map<String, String>? header,
  }) async {
    bluePrint("ApiHelper>get $endPoint");
    final url = Uri.parse(AppConfig.baseurl + endPoint);
    try {
      var response = await http.get(url);
      greenPrint("ApiHelper>get response ${response.body}");
      return _returnResponse(response);
    } catch (e) {
      redPrint("ApiHelper>get error $e");
      rethrow;
    }
  }

  static Future<dynamic> post({
    required String endPoint,
    Map<String, String>? header,
    required Map<String, dynamic> body,
  }) async {
    bluePrint("ApiHelper>post $endPoint");
    final url = Uri.parse(AppConfig.baseurl + endPoint);
    try {
      var response = await http.post(url, body: body);
      greenPrint("ApiHelper>post response ${response.body}");
      return _returnResponse(response);
    } catch (e) {
      redPrint("ApiHelper>post error $e");
      rethrow;
    }
  }

  static dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return json.decode(response.body);
      default:
        throw Exception("Error occured with code : ${response.statusCode}");
    }
  }
}
