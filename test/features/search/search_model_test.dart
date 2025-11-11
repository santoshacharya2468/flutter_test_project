import 'package:dreemz/features/search/data/model/response/image_response.dart';
import 'package:dreemz/features/search/data/model/response/image_search_response.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  late Map<String,dynamic> imageJson;
  late Map<String,dynamic>searchResultJson;
  setUpAll((){
   imageJson=
    {
      "id": 9939590,
      "type": "photo",
      "previewURL": "https://cdn.pixabay.com/photo/2025/11/05/20/57/monastery-9939590_150.jpg",
      "previewWidth": 112,
      "previewHeight": 150,
      "imageWidth": 3888,
      "imageHeight": 5184,
      "user":"santosh",
      "imageSize": 4384402};
   searchResultJson={
     "total":10,
     "totalHits":10,
     "hits":[
        imageJson
     ]
   };
  });
  test("Should parse the image response from json", (){
    final val = ImageResponse.fromJson(imageJson);
    expect(val, isA<ImageResponse>());
  });
  test("Should parse the image search response from json", (){
     final val= ImageSearchResponse.fromJson(searchResultJson);
     expect(val, isA<ImageSearchResponse>());
  });

}