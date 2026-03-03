import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio) = _ApiService;

  // Auth
  @POST('/auth/login')
  Future<dynamic> login(@Body() Map<String, dynamic> credentials);

  @POST('/auth/register')
  Future<dynamic> register(@Body() Map<String, dynamic> userData);

  @POST('/auth/logout')
  Future<void> logout();

  @GET('/auth/me')
  Future<dynamic> getCurrentUser();

  // Creators
  @GET('/creators/{id}')
  Future<dynamic> getCreator(@Path('id') String creatorId);

  @GET('/creators')
  Future<dynamic> getFeaturedCreators(@Query('search') String? search);

  @POST('/creators/{id}/follow')
  Future<void> followCreator(@Path('id') String creatorId);

  // Content
  @GET('/content/{id}')
  Future<dynamic> getContent(@Path('id') String contentId);

  @GET('/creators/{id}/content')
  Future<dynamic> getCreatorContent(
      @Path('id') String creatorId);

  @POST('/content')
  @MultiPart()
  Future<dynamic> uploadContent({
    @Part() required List<MultipartFile> files,
    @Part(name: 'creatorId') required String creatorId,
    @Part(name: 'type') required String type,
    @Part(name: 'accessType') required String accessType,
    @Part(name: 'price') String? price,
    @Part(name: 'caption') String? caption,
  });

  // Agencies
  @GET('/agencies/{id}')
  Future<dynamic> getAgency(@Path('id') String agencyId);

  @GET('/agencies/{id}/creators')
  Future<dynamic> getAgencyCreators(
      @Path('id') String agencyId);

  // Referrals
  @POST('/referrals')
  Future<dynamic> createReferralCode(
      @Body() Map<String, dynamic> data);

  @GET('/referrals/stats/{userId}')
  Future<dynamic> getReferralStats(@Path('userId') String userId);
}
