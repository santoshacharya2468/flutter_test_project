import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart';
import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  late FavoriteImageBloc imageBloc;
  late ImageResponse image;
  setUp((){
    imageBloc=FavoriteImageBloc();
    image=ImageResponse(
        id: 123,
        imageSize: 75735,
        previewHeight: 150,
        previewURL: "ff",
        previewWidth: 150,
        user: "santosh"
    );
  });
  tearDown((){
    imageBloc.close();
  });
  group("bloc test", (){


  test("Initial state should be empty data", (){
    expect(imageBloc.state.images, []);
  });
  test("Should add item to list", (){
    imageBloc.addOrRemoveFavoriteImage(image);
    expect(imageBloc.state.images.length, 1);
  });
  test("Should remove item from list", (){
    imageBloc.addOrRemoveFavoriteImage(image);
    imageBloc.addOrRemoveFavoriteImage(image);
    expect(imageBloc.state.images, []);
  });
  });
}