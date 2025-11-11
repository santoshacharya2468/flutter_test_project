// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageSearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageSearchEvent()';
}


}

/// @nodoc
class $ImageSearchEventCopyWith<$Res>  {
$ImageSearchEventCopyWith(ImageSearchEvent _, $Res Function(ImageSearchEvent) __);
}


/// Adds pattern-matching-related methods to [ImageSearchEvent].
extension ImageSearchEventPatterns on ImageSearchEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SearchImage value)?  searchImage,TResult Function( LoadMoreImages value)?  loadMoreImages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SearchImage() when searchImage != null:
return searchImage(_that);case LoadMoreImages() when loadMoreImages != null:
return loadMoreImages(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SearchImage value)  searchImage,required TResult Function( LoadMoreImages value)  loadMoreImages,}){
final _that = this;
switch (_that) {
case SearchImage():
return searchImage(_that);case LoadMoreImages():
return loadMoreImages(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SearchImage value)?  searchImage,TResult? Function( LoadMoreImages value)?  loadMoreImages,}){
final _that = this;
switch (_that) {
case SearchImage() when searchImage != null:
return searchImage(_that);case LoadMoreImages() when loadMoreImages != null:
return loadMoreImages(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String query)?  searchImage,TResult Function()?  loadMoreImages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SearchImage() when searchImage != null:
return searchImage(_that.query);case LoadMoreImages() when loadMoreImages != null:
return loadMoreImages();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String query)  searchImage,required TResult Function()  loadMoreImages,}) {final _that = this;
switch (_that) {
case SearchImage():
return searchImage(_that.query);case LoadMoreImages():
return loadMoreImages();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String query)?  searchImage,TResult? Function()?  loadMoreImages,}) {final _that = this;
switch (_that) {
case SearchImage() when searchImage != null:
return searchImage(_that.query);case LoadMoreImages() when loadMoreImages != null:
return loadMoreImages();case _:
  return null;

}
}

}

/// @nodoc


class SearchImage implements ImageSearchEvent {
  const SearchImage({required this.query});
  

 final  String query;

/// Create a copy of ImageSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchImageCopyWith<SearchImage> get copyWith => _$SearchImageCopyWithImpl<SearchImage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchImage&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'ImageSearchEvent.searchImage(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchImageCopyWith<$Res> implements $ImageSearchEventCopyWith<$Res> {
  factory $SearchImageCopyWith(SearchImage value, $Res Function(SearchImage) _then) = _$SearchImageCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchImageCopyWithImpl<$Res>
    implements $SearchImageCopyWith<$Res> {
  _$SearchImageCopyWithImpl(this._self, this._then);

  final SearchImage _self;
  final $Res Function(SearchImage) _then;

/// Create a copy of ImageSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchImage(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadMoreImages implements ImageSearchEvent {
  const LoadMoreImages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMoreImages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageSearchEvent.loadMoreImages()';
}


}




/// @nodoc
mixin _$ImageSearchState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageSearchState()';
}


}

/// @nodoc
class $ImageSearchStateCopyWith<$Res>  {
$ImageSearchStateCopyWith(ImageSearchState _, $Res Function(ImageSearchState) __);
}


/// Adds pattern-matching-related methods to [ImageSearchState].
extension ImageSearchStatePatterns on ImageSearchState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImageSearchInitial value)?  initial,TResult Function( ImageSearchLoading value)?  loading,TResult Function( ImageSearchSuccess value)?  success,TResult Function( ImageSearchError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImageSearchInitial() when initial != null:
return initial(_that);case ImageSearchLoading() when loading != null:
return loading(_that);case ImageSearchSuccess() when success != null:
return success(_that);case ImageSearchError() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImageSearchInitial value)  initial,required TResult Function( ImageSearchLoading value)  loading,required TResult Function( ImageSearchSuccess value)  success,required TResult Function( ImageSearchError value)  error,}){
final _that = this;
switch (_that) {
case ImageSearchInitial():
return initial(_that);case ImageSearchLoading():
return loading(_that);case ImageSearchSuccess():
return success(_that);case ImageSearchError():
return error(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImageSearchInitial value)?  initial,TResult? Function( ImageSearchLoading value)?  loading,TResult? Function( ImageSearchSuccess value)?  success,TResult? Function( ImageSearchError value)?  error,}){
final _that = this;
switch (_that) {
case ImageSearchInitial() when initial != null:
return initial(_that);case ImageSearchLoading() when loading != null:
return loading(_that);case ImageSearchSuccess() when success != null:
return success(_that);case ImageSearchError() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ImageResponse> images,  bool loadingMore)?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImageSearchInitial() when initial != null:
return initial();case ImageSearchLoading() when loading != null:
return loading();case ImageSearchSuccess() when success != null:
return success(_that.images,_that.loadingMore);case ImageSearchError() when error != null:
return error(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ImageResponse> images,  bool loadingMore)  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case ImageSearchInitial():
return initial();case ImageSearchLoading():
return loading();case ImageSearchSuccess():
return success(_that.images,_that.loadingMore);case ImageSearchError():
return error(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ImageResponse> images,  bool loadingMore)?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case ImageSearchInitial() when initial != null:
return initial();case ImageSearchLoading() when loading != null:
return loading();case ImageSearchSuccess() when success != null:
return success(_that.images,_that.loadingMore);case ImageSearchError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ImageSearchInitial implements ImageSearchState {
  const ImageSearchInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageSearchState.initial()';
}


}




/// @nodoc


class ImageSearchLoading implements ImageSearchState {
  const ImageSearchLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ImageSearchState.loading()';
}


}




/// @nodoc


class ImageSearchSuccess implements ImageSearchState {
  const ImageSearchSuccess(final  List<ImageResponse> images, this.loadingMore): _images = images;
  

 final  List<ImageResponse> _images;
 List<ImageResponse> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  bool loadingMore;

/// Create a copy of ImageSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageSearchSuccessCopyWith<ImageSearchSuccess> get copyWith => _$ImageSearchSuccessCopyWithImpl<ImageSearchSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchSuccess&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_images),loadingMore);

@override
String toString() {
  return 'ImageSearchState.success(images: $images, loadingMore: $loadingMore)';
}


}

/// @nodoc
abstract mixin class $ImageSearchSuccessCopyWith<$Res> implements $ImageSearchStateCopyWith<$Res> {
  factory $ImageSearchSuccessCopyWith(ImageSearchSuccess value, $Res Function(ImageSearchSuccess) _then) = _$ImageSearchSuccessCopyWithImpl;
@useResult
$Res call({
 List<ImageResponse> images, bool loadingMore
});




}
/// @nodoc
class _$ImageSearchSuccessCopyWithImpl<$Res>
    implements $ImageSearchSuccessCopyWith<$Res> {
  _$ImageSearchSuccessCopyWithImpl(this._self, this._then);

  final ImageSearchSuccess _self;
  final $Res Function(ImageSearchSuccess) _then;

/// Create a copy of ImageSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? images = null,Object? loadingMore = null,}) {
  return _then(ImageSearchSuccess(
null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<ImageResponse>,null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ImageSearchError implements ImageSearchState {
  const ImageSearchError(this.message);
  

 final  String message;

/// Create a copy of ImageSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageSearchErrorCopyWith<ImageSearchError> get copyWith => _$ImageSearchErrorCopyWithImpl<ImageSearchError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSearchError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ImageSearchState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ImageSearchErrorCopyWith<$Res> implements $ImageSearchStateCopyWith<$Res> {
  factory $ImageSearchErrorCopyWith(ImageSearchError value, $Res Function(ImageSearchError) _then) = _$ImageSearchErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ImageSearchErrorCopyWithImpl<$Res>
    implements $ImageSearchErrorCopyWith<$Res> {
  _$ImageSearchErrorCopyWithImpl(this._self, this._then);

  final ImageSearchError _self;
  final $Res Function(ImageSearchError) _then;

/// Create a copy of ImageSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ImageSearchError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
