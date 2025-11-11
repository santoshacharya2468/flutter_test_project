import 'package:dreemz/core/decorator/model_decorator.dart';
import 'package:equatable/equatable.dart';
part 'image_response.g.dart';

@responseModel
class ImageResponse extends Equatable {
  final int id;
  final String previewURL;
  final num previewWidth;
  final num previewHeight;
  final String user;
  final int imageSize;

  const ImageResponse({
    required this.id,
    required this.previewURL,
    required this.imageSize,
    required this.user,
    required this.previewWidth,
    required this.previewHeight,
  });

  factory ImageResponse.fromJson(Map<String, dynamic> json) =>
      _$ImageResponseFromJson(json);

  @override
  List<Object?> get props => [
    id,
    previewURL,
    previewWidth,
    previewHeight,
    user,
    imageSize,
  ];
}
