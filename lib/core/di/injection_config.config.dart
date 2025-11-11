// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dreemz/core/config/app_config.dart' as _i5;
import 'package:dreemz/core/di/local_module.dart' as _i200;
import 'package:dreemz/core/network/network_config.dart' as _i519;
import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart'
    as _i24;
import 'package:dreemz/features/search/data/repository/i_image_search_repository.dart'
    as _i840;
import 'package:dreemz/features/search/data/repository/image_search_repository.dart'
    as _i717;
import 'package:dreemz/features/search/presentation/bloc/image_search_bloc.dart'
    as _i599;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:quantum_fetch/quantum_fetch.dart' as _i779;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final localModule = _$LocalModule();
    gh.factory<_i24.FavoriteImageBloc>(() => _i24.FavoriteImageBloc());
    gh.lazySingleton<_i5.AppConfig>(() => _i5.AppConfig());
    gh.factory<_i779.QuantumFetchConfig>(
      () => _i519.AppFetchConfig(gh<_i5.AppConfig>()),
    );
    gh.factory<_i779.IQuantumFetch>(
      () => localModule.quantumFetch(gh<_i779.QuantumFetchConfig>()),
    );
    gh.factory<_i840.IImageSearchRepository>(
      () => _i717.ImageSearchRepository(gh<_i779.IQuantumFetch>()),
    );
    gh.factory<_i599.ImageSearchBloc>(
      () => _i599.ImageSearchBloc(gh<_i840.IImageSearchRepository>()),
    );
    return this;
  }
}

class _$LocalModule extends _i200.LocalModule {}
