import 'package:dreemz/core/widget/app_grid_view.dart';
import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart';
import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:dreemz/features/search/presentation/widget/image_grid_item_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImageGridView extends StatelessWidget {
  final List<ImageResponse> images;
  final Function(ImageResponse image) onFavoriteTap;
  final VoidCallback? onLoadMore;
  final bool loadingMore;
  const ImageGridView({
    super.key,
    required this.images,
    this.loadingMore = false,
    required this.onFavoriteTap,
    this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteImageBloc, FavoriteImageState>(
      builder: (context, state) {
        return AppGridView(
          itemCount: images.length,
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          onScrollEnd: onLoadMore,
          crossAxisSpacing: 16,
          loadingMore: loadingMore,
          itemBuilder: (context, index) {
            final isFavorite = state.images.contains(images[index]);
            return Card(
              child: ImageGridItemView(
                image: images[index],

                isFavorite: isFavorite,
                onFavoriteTap: () => onFavoriteTap(images[index]),
              ),
            );
          },
        );
      },
    );
  }
}
