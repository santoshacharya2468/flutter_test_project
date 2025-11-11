part of 'image_search_bloc.dart';

@freezed
abstract class ImageSearchEvent with _$ImageSearchEvent {
  const factory ImageSearchEvent.searchImage({required String query}) =
      SearchImage;

  const factory ImageSearchEvent.loadMoreImages() = LoadMoreImages;
}
