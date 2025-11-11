import 'package:dreemz/core/config/app_env.dart';
import 'package:dreemz/core/di/injection_config.dart';
import 'package:dreemz/core/router/app_router.dart';
import 'package:dreemz/core/theme/app_theme.dart';
import 'package:dreemz/features/favorite/presentation/bloc/favorite_image_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  await AppEnv().initialize();
  runApp(const AppStarter());
}

class AppStarter extends StatefulWidget {
  const AppStarter({super.key});

  @override
  State<AppStarter> createState() => _AppStarterState();
}

class _AppStarterState extends State<AppStarter> {
  final _appRouter = AppRouter();
  final _favoriteImageBloc = FavoriteImageBloc();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => _favoriteImageBloc,
      child: MaterialApp.router(
        routerConfig: _appRouter.config(),
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        theme: appTheme(),
        darkTheme: appTheme(),
      ),
    );
  }
}
