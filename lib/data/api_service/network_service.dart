import 'package:dio/dio.dart';
import 'package:practical_test/domain/models/post_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:practical_test/shared/constants/uri.dart';
part 'network_service.g.dart';

@RestApi(baseUrl: "")
abstract class NetworkService {
  factory NetworkService(
    Dio dio,
  ) = _NetworkService;

  @GET(getPostsUrl)
  Future<dynamic> getPosts();

  @GET(getPostsDetailsByIdUrl)
  Future<PostModel> getPostDetailsById(@Path() int postId);

}