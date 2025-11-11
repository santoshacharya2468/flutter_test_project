import 'package:dreemz/core/decorator/model_decorator.dart';
import 'package:dreemz/features/search/data/model/response/image_response.dart';

part 'image_search_response.g.dart';

@responseModel
class ImageSearchResponse {
  final int total;
  final int totalHits;
  final List<ImageResponse> hits;

  ImageSearchResponse({
    required this.total,
    required this.totalHits,
    required this.hits,
  });

  factory ImageSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageSearchResponseFromJson(json);
}
