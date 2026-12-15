import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:wiremit_take_home/dependency_injection.dart';
import 'package:wiremit_take_home/features/dashboard/bloc/settings_bloc.dart';
import 'package:wiremit_take_home/routing/nav.dart';
import 'package:common_ui/common_ui.dart';

void main() async {
  await configureDependencies();
  runApp(const App());
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();

  void _portraitModeOnly() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    _portraitModeOnly();
    return BlocProvider(
      create: (_) => getIt<SettingsBloc>()..add(SettingsRequested()),
      child: ChangeNotifierProvider(
        create: (_) => CommonTheme(),
        child: MaterialApp.router(
          title: 'Wiremit - DM',
          theme: CommonTheme.light,
          darkTheme: CommonTheme.dark,
          themeMode: ThemeMode.system,
          routerConfig: _appRouter.config(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}