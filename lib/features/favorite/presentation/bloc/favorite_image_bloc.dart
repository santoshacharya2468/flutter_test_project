import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

class FavoriteImageState {
  final List<ImageResponse> images;
  const FavoriteImageState({required this.images});
}

@injectable
class FavoriteImageBloc extends Cubit<FavoriteImageState> {
  FavoriteImageBloc() : super(FavoriteImageState(images: []));

  void addOrRemoveFavoriteImage(ImageResponse image) {
    if (state.images.contains(image)) {
      emit(
        FavoriteImageState(
          images: state.images.where((e) => e.id != image.id).toList(),
        ),
      );
    } else {
      emit(FavoriteImageState(images: [...state.images, image]));
    }
  }
}
