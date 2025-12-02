import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:practical_test/domain/models/post_model.dart';
import 'package:practical_test/domain/providers/home_provider.dart';
import 'package:practical_test/shared/constants/colors.dart';
import 'package:practical_test/shared/navigation/app_router.dart';
import 'package:practical_test/shared/navigation/routes.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';
import 'package:provider/provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  Timer? _timer;
  bool _isVisible = false;

  @override
  void dispose() {
    _stopTimer();
    // We do NOT dispose widget.post.secondsNotifier here because
    // the model lives in the Provider list, and we want to keep the state
    // if we scroll back up.
    super.dispose();
  }

  void _startTimer() {
    if (_isVisible && (_timer == null || !_timer!.isActive)) {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        // OPTIMIZATION: This does NOT trigger a widget rebuild.
        // It only updates the value in memory.
        widget.post.secondsNotifier.value++;
      });
    }
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  void _handleVisibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction > 0.5) {
      if (!_isVisible) {
        _isVisible = true;
        _startTimer();
      }
    } else {
      if (_isVisible) {
        _isVisible = false;
        _stopTimer();
      }
    }
  }

  // Helper for formatting
  String _formatDuration(int totalSeconds) {
    if (totalSeconds < 60) {
      return "$totalSeconds sec ago";
    } else if (totalSeconds < 3600) {
      return "${totalSeconds ~/ 60} min ago";
    } else {
      return "${totalSeconds ~/ 3600} hr ago";
    }
  }

  void _openDetails() {
    var provider = Provider.of<HomeProvider>(context, listen: false);
    provider.markAsRead(widget.post.id);
    navigatorKey.currentContext!.push(postDetailsRoute, extra: {'postId': widget.post.id});
  }

  @override
  Widget build(BuildContext context) {
    // Unique key for VisibilityDetector
    final Key key = ValueKey('post-${widget.post.id}');

    return VisibilityDetector(
      key: key,
      onVisibilityChanged: _handleVisibilityChanged,
      child: GestureDetector(
        onTap: _openDetails,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveManager.defaultHorizontalPadding,
            vertical: ResponsiveManager.height(2),
          ),
          margin: EdgeInsets.only(bottom: ResponsiveManager.height(1.5)),
          decoration: BoxDecoration(
            // Use withValues/withOpacity depending on Flutter version
            color: widget.post.isRead == 1 ? kWhite : kYellow.withOpacity(0.3),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: kGrey),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.post.title,
                      style: text16w600Primary, // Your style
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    addVerticalSpace(1),
                    Text(
                      widget.post.body,
                      style: text12w400Grey, // Your style
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              addHorizontalSpace(5),
              ValueListenableBuilder<int>(
                valueListenable: widget.post.secondsNotifier,
                builder: (context, value, child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.timer, size: 14, color: Colors.blue),
                        const SizedBox(width: 4),
                        Text(
                          _formatDuration(value),
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
