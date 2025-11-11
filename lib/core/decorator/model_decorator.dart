import 'package:json_annotation/json_annotation.dart';

const requestModel = JsonSerializable(createFactory: false);

const responseModel = JsonSerializable(
  createFactory: true,
  createToJson: false,
);
