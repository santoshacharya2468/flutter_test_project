import 'package:dreemz/core/router/app_router.gr.dart';
import 'package:dreemz/core/widget/base_view.dart';
import 'package:dreemz/core/widget/no_result_view.dart';
import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart';
import 'package:dreemz/features/search/presentation/widget/image_grid_view.dart';
import 'package:flutter/material.dart';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class FavoriteImagesPage extends StatefulWidget {
  const FavoriteImagesPage({super.key});

  @override
  State<FavoriteImagesPage> createState() => _FavoriteImagesPageState();
}

class _FavoriteImagesPageState extends State<FavoriteImagesPage> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteImageBloc, FavoriteImageState>(
      builder: (context, state) {
        return BaseView(
          title: 'My favorite images',
          automaticallyImplyLeading: false,
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              context.router.push(SearchImageRoute());
            },
            child: const Icon(Icons.add_a_photo),
          ),
          body: state.images.isEmpty
              ? const NoResultView(message: 'Your favorite list is empty')
              : ImageGridView(
                  images: state.images,

                  onFavoriteTap: (img) {
                    context.read<FavoriteImageBloc>().addOrRemoveFavoriteImage(
                      img,
                    );
                  },
                ),
        );
      },
    );
  }
}
