// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i3;
import 'package:dreemz/features/favorite/presentation/page/favorite_image_page.dart'
    as _i1;
import 'package:dreemz/features/search/presentation/page/search_image_page.dart'
    as _i2;

/// generated route for
/// [_i1.FavoriteImagesPage]
class FavoriteImagesRoute extends _i3.PageRouteInfo<void> {
  const FavoriteImagesRoute({List<_i3.PageRouteInfo>? children})
    : super(FavoriteImagesRoute.name, initialChildren: children);

  static const String name = 'FavoriteImagesRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i1.FavoriteImagesPage();
    },
  );
}

/// generated route for
/// [_i2.SearchImagePage]
class SearchImageRoute extends _i3.PageRouteInfo<void> {
  const SearchImageRoute({List<_i3.PageRouteInfo>? children})
    : super(SearchImageRoute.name, initialChildren: children);

  static const String name = 'SearchImageRoute';

  static _i3.PageInfo page = _i3.PageInfo(
    name,
    builder: (data) {
      return const _i2.SearchImagePage();
    },
  );
}
