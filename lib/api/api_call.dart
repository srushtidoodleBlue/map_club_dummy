import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pretty_dio_logger/flutter_pretty_dio_logger.dart';
import 'package:get/get.dart';
import 'package:map_club_new/api/apis.dart';
import 'package:map_club_new/const/local_storage_constant.dart';
import 'package:map_club_new/main.dart';
import 'package:map_club_new/widgets/custom_function.dart';
import 'package:map_club_new/widgets/show_toast.dart';

class ApiCall {
  ApiCall._internal() {
    _dio.interceptors.clear();

    _dio.interceptors.add(
      PrettyDioLogger(
        queryParameters: true,
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        showProcessingTime: true,
        showCUrl: true,
        canShowLog: kDebugMode,
      ),
    );

    // Core retry-on-Forbidden/Unauthorized interceptor
    _dio.interceptors.add(
      dio.InterceptorsWrapper(
        onError: (dio.DioException e, handler) async {
          try {
            final data = e.response?.data;
            String? errorCode;
            if (data is Map && data['error'] is Map) {
              errorCode = data['error']['code']?.toString();
            }

            final status = e.response?.statusCode ?? 0;
            final isForbidden = status == 403 || errorCode == "FORBIDDEN";
            final isUnauthorized = status == 401 || errorCode == "UNAUTHORIZED";

            // Only attempt once per request
            final alreadyRetried = e.requestOptions.extra['retried'] == true;

            if ((isForbidden || isUnauthorized) && !alreadyRetried) {
              // 1) Ensure token is refreshed (single-flight)
              await _ensureTokenRefreshed();

              // 2) Retry the original request with new token
              final newToken = localStorage.read(LocalStorageConstant.token);
              final req = e.requestOptions;

              // update Authorization header if present or if caller expects auth
              final headers = Map<String, dynamic>.from(req.headers);
              headers['Authorization'] = 'Bearer $newToken';

              final newOptions = dio.Options(
                method: req.method,
                headers: headers,
                responseType: req.responseType,
                contentType: req.contentType,
                followRedirects: req.followRedirects,
                receiveDataWhenStatusError: req.receiveDataWhenStatusError,
                validateStatus: req.validateStatus,
                receiveTimeout: req.receiveTimeout,
                sendTimeout: req.sendTimeout,
              );

              // Mark as retried to avoid loops
              req.extra['retried'] = true;

              final cloneResponse = await _dio.request<dynamic>(
                req.path,
                data: req.data,
                queryParameters: req.queryParameters,
                options: newOptions,
                cancelToken: req.cancelToken,
                onReceiveProgress: req.onReceiveProgress,
                onSendProgress: req.onSendProgress,
              );

              return handler.resolve(cloneResponse);
            }
          } catch (retryErr, st) {
            log('Retry failed: $retryErr\n$st');
            // fall-through to the next line to pass original error
          }
          return handler.next(e);
        },
      ),
    );
  }

  static final ApiCall _instance = ApiCall._internal();
  static ApiCall get instance => _instance;

  static final dio.Dio _dio = dio.Dio(dio.BaseOptions(baseUrl: APIS.baseUrl));

  // A clean Dio instance for token refresh ONLY (no interceptors!)
  static final dio.Dio _refreshDio = dio.Dio(
    dio.BaseOptions(baseUrl: APIS.baseUrl),
  );

  // Single-flight control so multiple 401/403s wait on one refresh
  Completer<void>? _refreshCompleter;

  Future<void> _ensureTokenRefreshed() async {
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future; // wait for in-progress refresh
    }
    _refreshCompleter = Completer<void>();
    try {
      await _refreshToken(); // throws if fails
      _refreshCompleter!.complete();
    } catch (e) {
      _refreshCompleter!.completeError(e);
      rethrow;
    } finally {
      _refreshCompleter = null;
    }
  }

  /// Call refresh endpoint without interceptors.
  /// IMPORTANT: Do NOT use Get.context or showToast here (can be null in background flows).
  Future<void> _refreshToken() async {
    try {
      // Build minimal headers. If your API requires a refresh token, put it here.
      final refreshHeaders = <String, dynamic>{
        "client-platform": "MOBILE",
        // Example if you store refresh token separately:
        // "Authorization": "Bearer ${localStorage.read(LocalStorageConstant.refreshToken)}",
        // If your server refreshes using the access token itself, omit or include as required:
        "Authorization": "Bearer ${localStorage.read(LocalStorageConstant.token)}",
      };

      final resp = await _refreshDio.get(
        APIS.refreshToken,
        options: dio.Options(headers: refreshHeaders),
      );

      if (resp.statusCode == 200) {
        final data = resp.data['data'];
        String token = '';

        if (data is List && data.isNotEmpty && data[0] is Map) {
          token = data[0]['accessToken']?.toString() ?? '';
        } else if (data is Map && data['accessToken'] != null) {
          token = data['accessToken']?.toString() ?? '';
        }

        if (token.isEmpty) {
          throw Exception('Refresh succeeded but accessToken missing');
        }

        // Persist for subsequent calls
        localStorage.write(LocalStorageConstant.token, token);
      } else {
        throw Exception('Refresh failed with ${resp.statusCode}');
      }
    } on dio.DioException catch (e) {
      // Don’t toast here; bubble up so the original request can fail normally.
      final status = e.response?.statusCode;
      throw Exception('Refresh error (HTTP $status): ${e.message}');
    } catch (e) {
      throw Exception('Refresh error: $e');
    }
  }

  // ------------------- Public API methods (unchanged behavior) -------------------

  Future<dynamic> postApiCall({
    @required String? endPoint,
    bool showError = true,
    required BuildContext context,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? body,
    String? successMessage,
    bool isLoader = false,
    bool isServer = false,
    int? actionCode,
    Map<String, dynamic>? header,
    bool isFormData = false,
    bool showSuccess = false,
    bool isToken = true,
  }) async {
    Map<String, dynamic> dioHeaders =
        header ??
            {
              "client-platform": "MOBILE",
              'Content-Type': isFormData ? 'multipart/form-data' : 'application/json',
              if (isToken)
                "Authorization": "Bearer ${localStorage.read(LocalStorageConstant.token)}",
              "client-timestamp": DateTime.now().millisecondsSinceEpoch,
            };

    try {
      dio.Response response;

      if (isFormData) {
        dio.FormData formData = dio.FormData.fromMap(body ?? {});
        response = await _dio.post(
          endPoint!,
          data: formData,
          queryParameters: queryParams,
          options: dio.Options(headers: dioHeaders),
        );
      } else {
        response = await _dio.post(
          endPoint!,
          data: body,
          queryParameters: queryParams,
          options: dio.Options(headers: dioHeaders),
        );
      }

      if (isLoader) hideLoader();

      if (response.statusCode == 200) {
        if (response.data['success'] == true) {
          if (showSuccess) {
            final data = response.data['data'];
            String message = '';

            if (data is List && data.isNotEmpty && data[0] is Map) {
              message = data[0]['message'] ?? '';
            } else if (data is Map && data['message'] != null) {
              message = data['message'];
            } else if (data is String) {
              message = data;
            }

            showToast(0, msg: successMessage ?? message, context: context);
          }
          return response.data;
        } else {
          if ((response.data)['error'] != null && showError) {
            final err = response.data['error'];
            final errMsg = (err is Map && err['message'] != null)
                ? err['message']
                : 'Something went wrong';
            showToast(1, msg: errMsg, context: context);
          }
          return response.data;
        }
      } else {
        final msg = response.data is Map && response.data['message'] != null
            ? response.data['message']
            : 'API call failed with status code: ${response.statusCode}';
        showToast(1, msg: msg, context: context);
        log(msg);
      }
    } on dio.DioException catch (e) {
      if (isLoader) hideLoader();
      _handleDioError(e, context);
    }
  }

  Future<dynamic> getApiCall({
    @required String? endPoint,
    Map<String, dynamic>? queryParams,
    bool isLoader = false,
    required BuildContext context,
    bool isServer = false,
    String? successMessage,
    int? actionCode,
    bool isLogin = true,
    bool showSuccess = false,
  }) async {
    try {
      dio.Response response = await _dio.get(
        endPoint!,
        queryParameters: queryParams,
        options: dio.Options(
          headers: {
            "client-platform": "MOBILE",
            "Authorization": "Bearer ${localStorage.read(LocalStorageConstant.token)}",
          },
        ),
      );

      if (isLoader) hideLoader();

      if (response.statusCode == 200) {
        if (response.data['success'] == true) {
          if (showSuccess) {
            String message = '';
            final data = response.data['data'];

            if (data is List && data.isNotEmpty && data[0] is Map) {
              message = data[0]['message'] ?? '';
            } else if (data is Map && data['message'] != null) {
              message = data['message'];
            } else if (data is String) {
              message = data;
            }

            showToast(0, msg: successMessage ?? message, context: context);
          }
        } else {
          if (response.data['message'] != null) {
            showToast(1, msg: (response.data)['message'], context: context);
          } else {
            showToast(1, msg: response.data['error']['message'], context: context);
          }
        }
        return response.data;
      } else {
        final msg = response.data is Map && response.data['message'] != null
            ? response.data['message']
            : 'API call failed with status code: ${response.statusCode}';
        showToast(1, msg: msg, context: context);
        log(msg);
      }
    } on dio.DioException catch (e) {
      if (isLoader) hideLoader();
      _handleDioError(e, context);
    }
  }

  Future<dynamic> deleteApiCall({
    @required String? endPoint,
    Map<String, dynamic>? queryParams,
    bool isLoader = false,
    required BuildContext context,
    bool isServer = false,
    String? successMessage,
    int? actionCode,
    bool isLogin = true,
    bool showSuccess = false,
  }) async {
    try {
      dio.Response response = await _dio.delete(
        endPoint!,
        queryParameters: queryParams,
        options: dio.Options(
          headers: {
            "client-platform": "MOBILE",
            "Authorization": "Bearer ${localStorage.read(LocalStorageConstant.token)}",
          },
        ),
      );

      if (isLoader) hideLoader();

      if (response.statusCode == 200) {
        if (response.data['success'] == true) {
          if (showSuccess) {
            String message = '';
            final data = response.data['data'];

            if (data is List && data.isNotEmpty && data[0] is Map) {
              message = data[0]['message'] ?? '';
            } else if (data is Map && data['message'] != null) {
              message = data['message'];
            } else if (data is String) {
              message = data;
            }

            showToast(0, msg: successMessage ?? message, context: context);
          }
        } else {
          if (response.data['message'] != null) {
            showToast(1, msg: (response.data)['message'], context: context);
          } else {
            showToast(1, msg: response.data['error']['message'], context: context);
          }
        }
        return response.data;
      } else {
        final msg = response.data is Map && response.data['message'] != null
            ? response.data['message']
            : 'API call failed with status code: ${response.statusCode}';
        showToast(1, msg: msg, context: context);
        log(msg);
      }
    } on dio.DioException catch (e) {
      if (isLoader) hideLoader();
      _handleDioError(e, context);
    }
  }

  // Legacy: keep a public refresh if you need to call it manually (uses safe path)
  Future<void> refreshToken(BuildContext context) => _ensureTokenRefreshed();

  String _handleDioError(dio.DioException error, BuildContext context) {
    String errMsg = '-';
    final errData = error.response?.data;

    if (errData is Map && errData['error'] is Map) {
      errMsg = errData['error']['message'] ?? '-';
    } else if (errData is Map && errData['message'] != null) {
      errMsg = errData['message'];
    } else if (errData is String) {
      errMsg = errData;
    }

    // Safe: we have context here because public methods pass it in.
    showToast(1, msg: errMsg, context: context);

    switch (error.type) {
      case dio.DioExceptionType.connectionTimeout:
        return "Connection timeout. Please try again.";
      case dio.DioExceptionType.sendTimeout:
        return "Request send timeout. Please try again.";
      case dio.DioExceptionType.receiveTimeout:
        return "Response timeout. Please try again.";
      case dio.DioExceptionType.badResponse:
        return "Received invalid status code: ${error.response?.statusCode}";
      case dio.DioExceptionType.cancel:
        return "Request to the server was cancelled.";
      case dio.DioExceptionType.connectionError:
        return "No Internet connection.";
      default:
        return "Something went wrong. Please try again.";
    }
  }
}
