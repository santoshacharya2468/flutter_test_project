import 'package:dreemz/core/decorator/model_decorator.dart';

part 'image_search_request.g.dart';

@requestModel
class ImageSearchRequest {
  final String q;
  final int page;

  ImageSearchRequest({required this.q, this.page = 1});

  Map<String, dynamic> toJson() => _$ImageSearchRequestToJson(this);
}
