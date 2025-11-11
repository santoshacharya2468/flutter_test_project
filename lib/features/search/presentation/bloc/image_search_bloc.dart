import 'package:dreemz/features/search/data/model/request/image_search_request.dart';
import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:dreemz/features/search/data/repository/i_image_search_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'image_search_event.dart';
part 'image_search_state.dart';
part 'image_search_bloc.freezed.dart';

@injectable
class ImageSearchBloc extends Bloc<ImageSearchEvent, ImageSearchState> {
  final IImageSearchRepository repository;
  String? query;

  ImageSearchBloc(this.repository) : super(ImageSearchState.initial()) {
    on<ImageSearchEvent>((event, emit) async {
      await event.when(
        searchImage: (query) async {
          this.query = query;
          emit(ImageSearchState.loading());
          final response = await repository.searchImages(
            ImageSearchRequest(q: query),
          );
          if (response.success) {
            emit(ImageSearchState.success(response.data?.hits ?? [], false));
          } else {
            emit(ImageSearchState.error(response.message ?? "Unknown Error"));
          }
        },
        loadMoreImages: () async {
          await state.whenOrNull(
            success: (images, loadingMore) async {
              if (!loadingMore) {
                final hasMore = images.length % 20 == 0;
                if (!hasMore) {
                  return;
                }
                emit(ImageSearchState.success(images, true));
                final response = await repository.searchImages(
                  ImageSearchRequest(
                    q: query ?? '',
                    page: images.length ~/ 20 + 1,
                  ),
                );
                if (response.success) {
                  emit(
                    ImageSearchState.success([
                      ...images,
                      ...response.data?.hits ?? [],
                    ], false),
                  );
                } else {
                  emit(
                    ImageSearchState.error(response.message ?? "Unknown Error"),
                  );
                }
              }
            },
          );
        },
      );
    });
  }
}
