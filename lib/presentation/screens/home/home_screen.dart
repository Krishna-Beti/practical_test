import 'package:flutter/material.dart';
import 'package:practical_test/domain/models/post_model.dart';
import 'package:practical_test/domain/providers/home_provider.dart';
import 'package:practical_test/presentation/screens/home/components/post_card.dart';
import 'package:practical_test/shared/constants/colors.dart';
import 'package:practical_test/shared/utils/responsive_manager.dart';
import 'package:practical_test/shared/utils/textstyles/textstyles.dart';
import 'package:practical_test/shared/widgets/exception_widget.dart';
import 'package:practical_test/shared/widgets/no_data.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      getData();
    });
  }

  Future<void> getData() async {
    var provider = Provider.of<HomeProvider>(context, listen: false);
    provider.clearPosts();
    provider.getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Screen")),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveManager.defaultHorizontalPadding,
          vertical: ResponsiveManager.height(2),
        ),
        child: Consumer<HomeProvider>(
          builder: (context, provider, child) {
            return provider.isLoading ?
                Center(child: CircularProgressIndicator(color: kPrimaryColor,),):
              !provider.isLoading && provider.errorMessage.isNotEmpty
                ? Center(
                    child: ExceptionWidget(
                      message: provider.errorMessage,
                      onPressed: () {
                        getData();
                      },
                    ),
                  )
                : !provider.isLoading && provider.posts.isEmpty
                ? NoDataWidget(
                    onPressed: () {
                      getData();
                    },
                  )
                : RefreshIndicator(
                color: kPrimaryColor,
                onRefresh: () async {
                  getData();
                },
                  child: ListView.builder(
                      itemCount: provider.posts.length,
                      itemBuilder: (context, index) {
                        bool isLoading = provider.isLoading;
                        PostModel postModel = isLoading ? PostModel(id: 0, userId: 0, title: "Testing Title", body: "Testing Description is here for displaying\nskeletonizer effect on the frontend UI till loading is completed")
                            : provider.posts[index];
                        return PostCard(post: postModel,);
                      },
                    ),
                );
          },
        ),
      ),
    );
  }
}
