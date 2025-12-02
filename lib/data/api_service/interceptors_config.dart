import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:practical_test/data/api_service/api_error_handler.dart';
import 'package:practical_test/exception_handlers/app_exceptions.dart';
import 'package:practical_test/l10n/app_localizations.dart';
import 'package:practical_test/shared/navigation/app_router.dart';

void configureInterceptors(Dio dio, BuildContext context) {
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) => handleRequest(options, handler),
      onResponse:
          (response, handler) => handleResponse(response, handler, context),
      onError: (e, handler) => handleErrorResponse(e, handler, context),
    ),
  );
  dio.options.validateStatus = (status) => status! < 600;
}

void handleRequest(RequestOptions options, RequestInterceptorHandler handler) {
  handler.next(options);
}

handleResponse(Response response, handler, BuildContext context) {
  print("On Response Method Invoked ----------------------> $response");
  print("On Response Method Invoked ----------------------> ${response.statusCode}");
  if (!kReleaseMode) {
    print("On Response Method Invoked ---------------------->");
  }
  try {
    if (response.statusCode == 500) {
      final error = DioException(
        requestOptions: response.requestOptions,
        error: CustomException("Internal Server Error."),
      );
      return handler.reject(error);
    } else if (response.statusCode == 401) {
      handleUnauthorizedResponse(context);
    } else {
      if (isErrorResponse(response.statusCode!)) {
        var errorMessage = "Service unavailable";
        if(response is Map && response.data.containsKey('message')) {
          errorMessage = response.data['message'];
        }
        // showErrorToast(context, errorMessage);
        final error = DioException(
          requestOptions: response.requestOptions,
          error: CustomException(errorMessage),
          type: DioExceptionType.unknown,
        );
        return handler.reject(error);
      }
    }
  } catch (e, s) {
    if (!kReleaseMode) {
      final error = DioException(
        requestOptions: response.requestOptions,
        error: CustomException("Service Unavailable"),
        type: DioExceptionType.unknown,
      );
      return handler.reject(error);
    }
  }
  handler.next(response);
}

handleErrorResponse(
  DioException e,
  ErrorInterceptorHandler handler,
  BuildContext context,
) {
  if (kDebugMode) {
    print('On Error Method Invoked ------------------->');
    print('On Error Method Invoked -------------------> ${e.message}');
  }
  stopLoader(navigatorKey.currentContext!);
  String errorMessage = '';
  BuildContext context = navigatorKey.currentContext!;
  print("Response Error Type ::::::::::::::::::::::::::: ${e.type}");
  print("Response Error Message ::::::::::::::::::::::::::: ${e.message}");
  print("Response Error Message ::::::::::::::::::::::::::: ${e.error}");
  if (e.response != null) {
    final response = e.response!;
    final statusCode = response.statusCode;
    String errorMessage = getStatusCode(statusCode!);
    if (errorMessage.isNotEmpty) {
      showErrorToast(context, errorMessage);
    }
  } else if (e.type == DioExceptionType.sendTimeout) {
    errorMessage = AppLocalizations.of(context)!.sendTimeoutError;
  } else if (e.type == DioExceptionType.receiveTimeout) {
    errorMessage = AppLocalizations.of(context)!.receiveTimeoutError;
  } else if (e.type == DioExceptionType.connectionTimeout) {
    errorMessage = AppLocalizations.of(context)!.connectionTimeoutError;
  } else if (e.type == DioExceptionType.badResponse) {
    errorMessage = AppLocalizations.of(context)!.badResponseError;
  } else if (e.type == DioExceptionType.badResponse) {
    errorMessage = AppLocalizations.of(context)!.badResponseError;
  } else if (e.type == DioExceptionType.cancel) {
    errorMessage = AppLocalizations.of(context)!.requestCancelledError;
  } /*else if (e.type == DioExceptionType.connectionError) {
    errorMessage = AppLocalizations.of(context)!.connectionError;
  }*/
  else {
    errorMessage = AppLocalizations.of(context)!.internetConnectionError;
  }

  // showErrorToast(context, errorMessage);
  // Create a custom DioException with your CustomException as the error
  final dioError = DioException(
    requestOptions: e.requestOptions,
    error: CustomException(errorMessage), // Pass your CustomException here
    type: e.type,
    message: errorMessage,
  );
  // Reject with the custom DioException
  handler.reject(dioError);

  if (!kReleaseMode) {
    if (kDebugMode) {
      print('Error Message -------------------> $errorMessage');
    }
  }
}

getStatusCode(int statusCode) {
  String code;
  final statusCodeMap = {
    400: AppLocalizations.of(navigatorKey.currentContext!)!.badRequestError,
    401: AppLocalizations.of(navigatorKey.currentContext!)!.unauthorizedError,
    403: AppLocalizations.of(navigatorKey.currentContext!)!.forbiddenError,
    404: AppLocalizations.of(navigatorKey.currentContext!)!.notFoundError,
    422:
        AppLocalizations.of(
          navigatorKey.currentContext!,
        )!.unprocessedEntityError,
    500: AppLocalizations.of(navigatorKey.currentContext!)!.internalServerError,
    502: AppLocalizations.of(navigatorKey.currentContext!)!.badGatewayError,
    503:
        AppLocalizations.of(
          navigatorKey.currentContext!,
        )!.serviceUnavailableError,
    504: AppLocalizations.of(navigatorKey.currentContext!)!.gatewayTimeoutError,
  };

  if (statusCodeMap.containsKey(statusCode)) {
    code = statusCodeMap[statusCode]!;
  } else {
    code = '';
  }
  return code;
}

void stopLoader(BuildContext context) {
  // context.read<AuthProvider>().stopLoader();
}
