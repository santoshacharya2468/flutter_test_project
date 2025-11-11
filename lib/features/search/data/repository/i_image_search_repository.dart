import 'package:dreemz/features/search/data/model/request/image_search_request.dart';
import 'package:dreemz/features/search/data/model/response/image_search_response.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

abstract class IImageSearchRepository {
  Future<APIResponse<ImageSearchResponse>> searchImages(
    ImageSearchRequest request,
  );
}
