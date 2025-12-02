import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:practical_test/data/api_service/api_service.dart';
import 'package:practical_test/domain/models/post_model.dart';
import 'package:practical_test/exception_handlers/app_exceptions.dart';
import 'package:practical_test/l10n/app_localizations.dart';
import 'package:practical_test/shared/navigation/app_router.dart';

class PostDetailsProvider extends ChangeNotifier {

  PostModel? postDetails;
  bool isLoading = false;
  String errorMessage = '';
  void startLoading() {
    errorMessage = '';
    isLoading = true;
    notifyListeners();
  }
  void stopLoading() {
    isLoading = false;
    notifyListeners();
  }

  // Get post details by Id
  Future<void> getPostDetails(int postId) async {
    startLoading();
    try {
      var response = await ApiService().networkService().getPostDetailsById(postId);
      postDetails = response;
      stopLoading();
    }
    on DioException catch (e) {
      final customException = e.error as CustomException;
      errorMessage = customException.message;
      stopLoading();
    }
    catch (e) {
      errorMessage = AppLocalizations.of(navigatorKey.currentContext!)!.somethingWentWrongError;
      stopLoading();
    }
  }

  // Clear post details
  void clearPostDetails() {
    postDetails = null;
    notifyListeners();
  }

}