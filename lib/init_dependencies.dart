import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/dio_client.dart';
import 'core/network/internet_connection_checker.dart';

final serviceLocator = GetIt.instance;

/// ملف حقن التبعيات (Dependency Injection).
/// نستخدم GetIt لتسجيل وإدارة الكائنات لكي تكون متاحة في جميع أنحاء التطبيق.
Future<void> initDependencies() async {
  // 1. Core & External Packages
  final sharedPreferences = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton(() => sharedPreferences);
  
  serviceLocator.registerLazySingleton(() => Dio());
  serviceLocator.registerLazySingleton(() => InternetConnectionChecker());

  // 2. Network Core
  serviceLocator.registerLazySingleton<DioClient>(
    () => DioClient(serviceLocator()),
  );
  
  serviceLocator.registerLazySingleton<ConnectionChecker>(
    () => ConnectionCheckerImpl(serviceLocator()),
  );

  // 3. Features
  // قم باستدعاء دوال التهيئة لكل ميزة هنا، مثال:
  // _initAuth();
}

// مثال لكيفية تهيئة ميزة المصادقة (سيتم تفعيلها لاحقاً):
// void _initAuth() {
//   // 1. Datasources
//   serviceLocator.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(serviceLocator()));
//   // 2. Repositories
//   serviceLocator.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(serviceLocator(), serviceLocator()));
//   // 3. Usecases
//   serviceLocator.registerLazySingleton(() => UserLogin(serviceLocator()));
//   // 4. Blocs
//   serviceLocator.registerFactory(() => AuthBloc(serviceLocator()));
// }
