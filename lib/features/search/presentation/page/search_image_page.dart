import 'package:auto_route/auto_route.dart';
import 'package:dreemz/core/di/injection_config.dart';
import 'package:dreemz/core/widget/app_search_box.dart';
import 'package:dreemz/core/widget/loading_placeholder.dart';
import 'package:dreemz/core/widget/no_result_view.dart';
import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart';
import 'package:dreemz/features/search/presentation/bloc/image_search_bloc.dart';

import 'package:dreemz/features/search/presentation/widget/image_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widget/app_error_view.dart';
import '../../../../core/widget/base_view.dart';

@RoutePage()
class SearchImagePage extends StatefulWidget {
  const SearchImagePage({super.key});

  @override
  State<SearchImagePage> createState() => _SearchImagePageState();
}

class _SearchImagePageState extends State<SearchImagePage> {
  final _imageSearchBloc = getIt<ImageSearchBloc>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _imageSearchBloc,
      child: BaseView(
        title: "Add new images",
        body: Column(
          spacing: 10,
          children: [
            AppSearchBox(
              hintText: "Search for images",
              onSearch: (q) {
                _imageSearchBloc.add(
                  ImageSearchEvent.searchImage(query: q ?? ''),
                );
              },
            ),
            Expanded(
              child: BlocBuilder<ImageSearchBloc, ImageSearchState>(
                builder: (context, state) {
                  return state.maybeMap(
                    orElse: () => const SizedBox(),
                    error: (error)=>AppErrorView(msg:  error.message),
                    loading: (state) => const LoadingPlaceholder(),

                    success: (state) => state.images.isNotEmpty
                        ? ImageGridView(
                            images: state.images,
                            loadingMore: state.loadingMore,

                            onLoadMore: () {
                              _imageSearchBloc.add(
                                ImageSearchEvent.loadMoreImages(),
                              );
                            },
                            onFavoriteTap: (img) {
                              context
                                  .read<FavoriteImageBloc>()
                                  .addOrRemoveFavoriteImage(img);
                            },
                          )
                        : const NoResultView(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
