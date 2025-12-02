import 'package:flutter/material.dart';
import 'package:practical_test/domain/providers/post_details_provider.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';
import 'package:practical_test/shared/widgets/exception_widget.dart';
import 'package:practical_test/shared/widgets/no_data.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'components/details_component.dart';

class PostDetailsScreen extends StatefulWidget {
  final int postId;
  const PostDetailsScreen({super.key, required this.postId});

  @override
  State<PostDetailsScreen> createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getData();
    });
  }

  void getData() async {
    var provider = Provider.of<PostDetailsProvider>(context, listen: false);
    provider.clearPostDetails();
    provider.getPostDetails(widget.postId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Post Details")),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveManager.defaultHorizontalPadding,
            vertical: ResponsiveManager.height(2),
          ),
          child: Consumer<PostDetailsProvider>(
            builder: (context, provider, child) {

              bool isLoading = provider.isLoading;

              int userId = isLoading ? 0 : provider.postDetails?.userId ?? 0;
              int postId = isLoading ? 0 : provider.postDetails?.id ?? 0;
              String title = isLoading ? "Testing Title" : provider.postDetails?.title ?? "";
              String body = isLoading ? "Testing Description is here for displaying\nskeletonizer effect on the frontend UI till loading is completed" : provider.postDetails?.body ?? "";

              return Skeletonizer(
                enabled: isLoading,
                child: !provider.isLoading && provider.errorMessage.isNotEmpty
                    ? Center(
                  child: ExceptionWidget(
                    message: provider.errorMessage,
                    onPressed: () {
                      getData();
                    },
                  ),
                )
                    : !provider.isLoading && provider.postDetails == null
                    ? NoDataWidget(
                  onPressed: () {
                    getData();
                  },
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DetailsComponent(title: "User Id", body: "$userId",),
                    addVerticalSpace(1),
                    DetailsComponent(title: "Post Id", body: "$postId",),
                    addVerticalSpace(1),
                    DetailsComponent(title: "Title", body: title,),
                    addVerticalSpace(1),
                    DetailsComponent(title: "Description", body: body,),
                  ],
                ),
              );
            },
          ),
        ),
    );
  }
}
