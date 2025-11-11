// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ImageSearchResponse _$ImageSearchResponseFromJson(Map<String, dynamic> json) =>
    ImageSearchResponse(
      total: (json['total'] as num).toInt(),
      totalHits: (json['totalHits'] as num).toInt(),
      hits: (json['hits'] as List<dynamic>)
          .map((e) => ImageResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
