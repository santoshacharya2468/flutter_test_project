import 'package:dreemz/core/utils/file.dart';
import 'package:dreemz/core/widget/dialog_view.dart';
import 'package:dreemz/features/favorite/presentation/widget/favorite_indicator_view.dart';
import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:flutter/material.dart';

class ImageGridItemView extends StatefulWidget {
  final ImageResponse image;
  final VoidCallback onFavoriteTap;
  final bool isFavorite;
  const ImageGridItemView({
    super.key,
    required this.image,
    required this.onFavoriteTap,
    required this.isFavorite,
  });

  @override
  State<ImageGridItemView> createState() => _ImageGridItemViewState();
}

class _ImageGridItemViewState extends State<ImageGridItemView> {
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.image.previewWidth / widget.image.previewHeight,
      child: InkWell(
        onTap: () async {
          if (widget.isFavorite) {
            final confirmed = await DialogViewHelper.showConfirmationDialog(
              context,
              title: "Remove from Favorites",
              body:
                  "Are you sure you want to remove this image from favorites?",
            );
            if (confirmed == true) widget.onFavoriteTap();
          } else {
            widget.onFavoriteTap();
          }
        },
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      widget.image.previewURL,
                      loadingBuilder: (context, child, loadingProgress) =>
                          loadingProgress == null
                          ? child
                          : const Center(child: CircularProgressIndicator()),
                      fit: BoxFit.cover,
                    ),

                    Visibility(
                      visible: widget.isFavorite,
                      child: Align(
                        alignment: Alignment.center,
                        child: FavoriteIndicatorView(),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(2.0),
              child: Column(
                children: [
                  Text(
                    widget.image.user,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    formatImageSize(widget.image.imageSize),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
