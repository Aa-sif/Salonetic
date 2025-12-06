import 'dart:convert';
import 'package:http/http.dart';
import 'package:salonetic/data/services/network_response.dart';

class NetworkCaller {
  /// GET Request
  Future<NetworkResponse> getRequest({
    required String url,
    required String token,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      Response response = await get(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'content-type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return NetworkResponse(
          statusCode: 200,
          isSuccess: true,
          responseData: decoded,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMassage: response.body,
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMassage: e.toString(),
      );
    }
  }

  /// POST Request
  Future<NetworkResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
    required String token,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      Response response = await post(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'content-type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decoded =
        response.body.isNotEmpty ? jsonDecode(response.body) : null;

        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
          responseData: decoded,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMassage: response.body,
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMassage: e.toString(),
      );
    }
  }

  /// POST Request for List Body (if needed)
  Future<NetworkResponse> postListRequest({
    required String url,
    required List<Map<String, dynamic>> body,
    required String token,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      Response response = await post(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'content-type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: true,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMassage: response.body,
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMassage: e.toString(),
      );
    }
  }

  /// DELETE Request
  Future<NetworkResponse> deleteRequest({
    required String url,
    required String token,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      Response response = await delete(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'content-type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return NetworkResponse(
          statusCode: 200,
          isSuccess: true,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMassage: response.body,
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMassage: e.toString(),
      );
    }
  }

  /// PUT Request
  Future<NetworkResponse> putRequest({
    required String url,
    Map<String, dynamic>? body,
    required String token,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      Response response = await put(
        uri,
        headers: {
          'Authorization': 'Bearer $token',
          'content-type': 'application/json',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final decoded =
        response.body.isNotEmpty ? jsonDecode(response.body) : null;

        return NetworkResponse(
          statusCode: 200,
          isSuccess: true,
          responseData: decoded,
        );
      } else {
        return NetworkResponse(
          statusCode: response.statusCode,
          isSuccess: false,
          errorMassage: response.body,
        );
      }
    } catch (e) {
      return NetworkResponse(
        statusCode: -1,
        isSuccess: false,
        errorMassage: e.toString(),
      );
    }
  }
}
