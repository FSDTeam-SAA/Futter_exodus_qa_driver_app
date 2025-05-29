import 'package:exodus_diver/core/constants/api/cache_constants.dart';
import 'package:exodus_diver/core/constants/socket/socket_constants.dart';
import 'package:exodus_diver/core/di/service_locator.dart';
import 'package:exodus_diver/core/network/models/hive_cache_model.dart';
import 'package:exodus_diver/core/routes/app_routes.dart';
import 'package:exodus_diver/core/routes/route_generator.dart';
import 'package:exodus_diver/core/services/navigation_service.dart';
import 'package:exodus_diver/core/services/socket_service.dart';
import 'package:exodus_diver/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/services/location_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register Hive adapter (you'll need to generate this)
  Hive.registerAdapter(HiveCacheModelAdapter());

  setupServiceLocator();

  // Open Hive boxes with the correct type
  await Hive.openBox<HiveCacheModel>(ApiCacheConstants.userCacheKey);

  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exodus',
      theme: AppTheme.light,
      // home: CheckThemeScreen(),
      navigatorKey: NavigationService().navigatorKey,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: RouteGenerator.generateRoute,
      navigatorObservers: [RouteObserver<PageRoute>()],
    );
  }
}
