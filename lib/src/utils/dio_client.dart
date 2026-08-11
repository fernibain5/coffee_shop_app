import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:coffee_shop_app/src/constants/shared_preferences_keys.dart';

part 'dio_client.g.dart';

@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_URL'] ?? '',
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
      headers: {
        'Accept': Headers.jsonContentType,
        'X-Tenant-Slug': dotenv.env['TENANT_SLUG'] ?? '',
      },
    ),
  );

  dio.interceptors.add(
    QueuedInterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = await SharedPreferences.getInstance();
        // Staff token takes priority on desktop; customer token used on mobile.
        // Only one will ever be populated on any given platform.
        final staffToken =
            prefs.getString(SharedPreferencesKeys.staffAuthToken)?.trim();
        final customerToken =
            prefs.getString(SharedPreferencesKeys.authToken)?.trim();
        final token = (staffToken?.isNotEmpty == true ? staffToken : null) ??
            (customerToken?.isNotEmpty == true ? customerToken : null);

        if (token == null) {
          options.headers.remove('Authorization');
        } else {
          options.headers['Authorization'] = 'Bearer $token';
        }

        handler.next(options);
      },
    ),
  );

  // The API wraps every successful response as `{ data: <result> }` and every
  // error response as `{ error: { statusCode, message } }`. Unwrap the former
  // here so repositories can parse `response.data` directly, and turn the
  // latter into a DioException with a readable `.message` here so a bad
  // response can never be silently parsed as if it had succeeded — no repo
  // or controller has to remember to check `response.data['error']` itself.
  dio.interceptors.add(
    InterceptorsWrapper(
      onResponse: (response, handler) {
        final data = response.data;
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          response.data = data['data'];
        }
        handler.next(response);
      },
      onError: (error, handler) {
        final extractedMessage = _extractErrorMessage(error);
        if (extractedMessage == null) {
          handler.next(error);
          return;
        }
        // DioException.message is final — rebuild it instead of mutating.
        handler.next(
          DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            type: error.type,
            error: error.error,
            stackTrace: error.stackTrace,
            message: extractedMessage,
          ),
        );
      },
    ),
  );

  ref.onDispose(dio.close);

  return dio;
}

/// Pulls the human-readable message out of this API's error envelope:
/// `{ error: { statusCode, message } }` (see HttpExceptionFilter on the
/// backend). Falls back to null (leaving DioException's own message intact)
/// if the response body isn't in that shape, e.g. for connection errors that
/// never got a response at all.
String? _extractErrorMessage(DioException error) {
  final data = error.response?.data;
  if (data is! Map<String, dynamic>) return null;

  final err = data['error'];
  if (err is Map<String, dynamic> && err['message'] != null) {
    final message = err['message'];
    // class-validator errors come back as a list of strings.
    return message is List ? message.join(', ') : message.toString();
  }
  if (data['message'] != null) {
    return data['message'].toString();
  }
  return null;
}
