
import 'package:dreemz/features/search/data/model/request/image_search_request.dart';
import 'package:dreemz/features/search/data/model/response/image_search_response.dart';
import 'package:dreemz/features/search/data/repository/i_image_search_repository.dart';
import 'package:dreemz/features/search/data/repository/image_search_repository.dart';
import 'package:dreemz/keys.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:quantum_fetch/quantum_fetch.dart';

import '../../core/network/quantum_fetch_mock.dart';

void main() {
  late IImageSearchRepository repository;
  late MockQuantumFetch mockClient;

  setUp(() {
    mockClient = MockQuantumFetch();
    repository = ImageSearchRepository(mockClient);
  });

  test("Should call client.get  with proper url and decoder", () async {
    final request = ImageSearchRequest(q: "nepal", page: 1);
    final mockResponse = APIResponse<ImageSearchResponse>(
      data: ImageSearchResponse(total: 1, hits: [],totalHits: 1), success: true,
    );

    when(
          () => mockClient.get<ImageSearchResponse>(
        "/?key=$pixabayApiKey&type=photo&q=${request.q}&page=${request.page}",
        decoder: any(named: "decoder"),
      ),
    ).thenAnswer((_) async => mockResponse);
    final result = await repository.searchImages(request);
    expect(result, mockResponse);
    verify(
          () => mockClient.get<ImageSearchResponse>(
        "/?key=$pixabayApiKey&type=photo&q=${request.q}&page=${request.page}",
        decoder: ImageSearchResponse.fromJson,
      ),
    ).called(1);
  });
}
