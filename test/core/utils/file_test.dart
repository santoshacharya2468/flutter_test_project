

import 'package:dreemz/core/utils/file.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  group("File utils test", (){
    test("Should convert to fixed one digit", (){
      final val =toFixedOneDigit(2.543);
      expect(val, '2.5');
    });
    test("Should format image size", (){
      expect(formatImageSize(990), "990");
      final bytes=1024*10;
      final val= formatImageSize(bytes);
      expect(val, "10K");
      final mbBytes=bytes*1024;
      expect(formatImageSize(mbBytes), "10M");
      final gbBytes=mbBytes*1024;
      expect(formatImageSize(gbBytes), "10GB");
    });

  });
}