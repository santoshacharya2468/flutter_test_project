import 'package:dreemz/features/search/data/model/request/image_search_request.dart';
import 'package:dreemz/features/search/data/model/response/image_search_response.dart';
import 'package:dreemz/keys.dart';
import 'package:injectable/injectable.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

import 'i_image_search_repository.dart';

@Injectable(as: IImageSearchRepository)
class ImageSearchRepository implements IImageSearchRepository {
  final IQuantumFetch client;
  ImageSearchRepository(this.client);
  @override
  Future<APIResponse<ImageSearchResponse>> searchImages(
    ImageSearchRequest request,
  ) {
    return client.get<ImageSearchResponse>(
      "/?key=$pixabayApiKey&type=photo&q=${request.q}&page=${request.page}",
      decoder: ImageSearchResponse.fromJson,
    );
  }
}
