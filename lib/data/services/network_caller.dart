import 'dart:convert';
import 'package:http/http.dart';
import 'package:salonetic/data/services/network_response.dart';

class NetworkCaller {
  /// GET Request
  // Future<NetworkResponse> getRequest({required String url, required String token,}) async {
  //   try {
  //     Uri uri = Uri.parse(url);
  //     Response response = await get(
  //       uri,
  //       headers: {
  //         'Authorization': 'Bearer $token',
  //         'content-type': 'application/json',
  //       },
  //     );
  //
  //     if (response.statusCode == 200) {
  //       final decoded = jsonDecode(response.body);
  //       return NetworkResponse(
  //         statusCode: 200,
  //         isSuccess: true,
  //         responseData: decoded,
  //       );
  //     } else {
  //       return NetworkResponse(
  //         statusCode: response.statusCode,
  //         isSuccess: false,
  //         errorMassage: response.body,
  //       );
  //     }
  //   } catch (e) {
  //     return NetworkResponse(
  //       statusCode: -1,
  //       isSuccess: false,
  //       errorMassage: e.toString(),
  //     );
  //   }
  // }
  Future<NetworkResponse> getRequest({
    required String url,
    String? token,
  }) async {
    try {
      Uri uri = Uri.parse(url);

      // Build headers dynamically
      final Map<String, String> headers = {
        'content-type': 'application/json',
      };

      // Only include Authorization if token is valid
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      final Response response = await get(uri, headers: headers);

      // Debug raw server output (helps catch HTML errors)
      // print("RESPONSE BODY FROM $url: ${response.body}");

      // Success (200 OK)
      if (response.statusCode == 200) {
        // Avoid JSON parsing crash if HTML is returned
        if (response.body.startsWith('<')) {
          return NetworkResponse(
            statusCode: 200,
            isSuccess: false,
            errorMassage: "Server returned HTML instead of JSON",
          );
        }

        final decoded = jsonDecode(response.body);

        return NetworkResponse(
          statusCode: 200,
          isSuccess: true,
          responseData: decoded,
        );
      }

      // Other error status codes
      return NetworkResponse(
        statusCode: response.statusCode,
        isSuccess: false,
        errorMassage: response.body,
      );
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

  /// POST Request for List Body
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
