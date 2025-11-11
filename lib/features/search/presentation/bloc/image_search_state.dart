part of 'image_search_bloc.dart';

@freezed
abstract class ImageSearchState with _$ImageSearchState {
  const factory ImageSearchState.initial() = ImageSearchInitial;
  const factory ImageSearchState.loading() = ImageSearchLoading;
  const factory ImageSearchState.success(
    List<ImageResponse> images,
    bool loadingMore,
  ) = ImageSearchSuccess;
  const factory ImageSearchState.error(String message) = ImageSearchError;
}
