import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:practical_test/data/api_service/api_service.dart';
import 'package:practical_test/data/local_storage_service/local_db_helper.dart';
import 'package:practical_test/domain/models/post_model.dart';
import 'package:practical_test/exception_handlers/app_exceptions.dart';
import 'package:practical_test/l10n/app_localizations.dart';
import 'package:practical_test/shared/navigation/app_router.dart';
import 'package:sqflite/sqflite.dart';

class HomeProvider extends ChangeNotifier {

  List<PostModel> posts = [];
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

  // Get posts bases on availability between local and server
  Future<void> getData() async {
    getLocalPosts().then((value) async {
      if(value.isEmpty) {
        getNetworkPosts();
      }
      else {
        posts = value;
        notifyListeners();
        syncRemoteAndLocal();
        posts = await getLocalPosts(needLoading: false);
        notifyListeners();
      }
    },);
  }

  // Sync local and remote data
  Future<void> syncRemoteAndLocal() async {
    try {
      var response = await ApiService().networkService().getPosts();
      List<PostModel> networkPosts = List<PostModel>.from(response.map((e) => PostModel.fromJson(e)));
      final db = await DBHelper.instance.database;
      final localRows = await db.query('posts');
      final Map<int, Map<String, Object?>> localMap = {
        for (var r in localRows) r['id'] as int: r
      };
      final batch = db.batch();
      for (final r in networkPosts) {
        final local = localMap[r.id];
        if (local == null) {
          // new: insert with random timers (already set)
          batch.insert('posts', r.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
        } else {
          // if title/body changed, update them but keep isRead & remainingSeconds
          final localRemaining = local['seconds'] as int? ?? r.secondsNotifier;
          final localIsRead = (local['isRead'] as int? ?? 0);
          if (local['title'] != r.title || local['body'] != r.body) {
            final updated = {
              'title': r.title,
              'body': r.body,
              'seconds': localRemaining,
              'isRead': localIsRead,
            };
            batch.update('posts', updated, where: 'id = ?', whereArgs: [r.id]);
          }
        }
      }
      await batch.commit(noResult: true);
    }
    on DioException catch (e) {}
    catch (e) {}
  }

  // Get posts from network
  Future<void> getNetworkPosts({bool needLoading = true}) async {
    if (needLoading) startLoading();
    try {
      var response = await ApiService().networkService().getPosts();
      var fetchedPosts = List<PostModel>.from(response.map((e) => PostModel.fromJson(e)));

      // Inject Random Time
      for (var post in fetchedPosts) {
        post.secondsNotifier.value = _getRandomSeconds();
      }

      posts = fetchedPosts;
      insertPosts(posts);
      if (needLoading) {
        stopLoading();
      }
      else {
        notifyListeners();
      }
    }
    on DioException catch (e) {
      final customException = e.error as CustomException;
      errorMessage = customException.message;
      if (needLoading) stopLoading();
    }
    catch (e) {
      errorMessage = AppLocalizations.of(navigatorKey.currentContext!)!.somethingWentWrongError;
      if (needLoading) stopLoading();
    }
  }

  // Get posts from local database
  Future<List<PostModel>> getLocalPosts({bool needLoading = true}) async {
    if (needLoading) startLoading();
    final db = await DBHelper.instance.database;
    final rows = await db.query('posts', orderBy: 'id ASC');
    if (needLoading) stopLoading();

    // Convert to Models
    List<PostModel> localPosts = rows.map((r) => PostModel.fromJson(r)).toList();

    // OPTIMIZATION: Inject Random Time directly into the Notifier
    // This ensures every time app opens, they start random, ignoring DB value.
    for (var post in localPosts) {
      post.secondsNotifier.value = _getRandomSeconds();
    }

    return localPosts;
  }

  // Insert posts to local database
  Future<void> insertPosts(List<PostModel> posts) async {
    final db = await DBHelper.instance.database;
    final batch = db.batch();
    for (final p in posts) {
      batch.insert(
        'posts',
        p.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  // Mark post as seen for current variable and in local database as well
  Future<void> markAsRead(int id) async {
    final db = await DBHelper.instance.database;
    await db.update('posts', {'isRead': true}, where: 'id = ?', whereArgs: [id]);
    int index = posts.indexWhere((element) => element.id == id);
    if(index != -1) {
      posts[index].isRead = 1;
      notifyListeners();
    }
  }

  // Get random seconds to show as initial time
  int _getRandomSeconds() {
    const options = [5, 10, 20, 25];
    return options[Random().nextInt(options.length)];
  }

  // Clear Posts
  void clearPosts() {
    posts = [];
  }

}