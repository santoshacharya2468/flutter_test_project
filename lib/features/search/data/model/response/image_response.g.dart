// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageResponse _$ImageResponseFromJson(Map<String, dynamic> json) =>
    ImageResponse(
      id: (json['id'] as num).toInt(),
      previewURL: json['previewURL'] as String,
      imageSize: (json['imageSize'] as num).toInt(),
      user: json['user'] as String,
      previewWidth: json['previewWidth'] as num,
      previewHeight: json['previewHeight'] as num,
    );
