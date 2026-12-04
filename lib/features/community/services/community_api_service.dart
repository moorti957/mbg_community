import '../../../core/network/api_client.dart';
import '../../../core/network/api_endpoints.dart';

class CommunityApiService {
  final ApiClient _apiClient;

  CommunityApiService({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient();

  Future<ApiResponse> getCommunityDetails({
    required String token,
    required int communityId,
  }) async {
    return await _apiClient.get(
      '${ApiEndpoints.communities}/$communityId',
      token: token,
    );
  }

  Future<ApiResponse> joinCommunity({
    required String token,
    required int communityId,
  }) async {
    return await _apiClient.post(
      '${ApiEndpoints.communities}/$communityId/join',
      token: token,
    );
  }

  Future<ApiResponse> createPost({
    required String token,
    required int communityId,
    required String body,
    String? title,
  }) async {
    return await _apiClient.post(
      '${ApiEndpoints.communities}/$communityId/posts',
      token: token,
      body: {'title': ?title, 'body': body},
    );
  }

  Future<ApiResponse> toggleLike({
    required String token,
    required int postId,
  }) async {
    return await _apiClient.post(
      '${ApiEndpoints.posts}/$postId/like',
      token: token,
    );
  }

  void dispose() => _apiClient.dispose();
}
