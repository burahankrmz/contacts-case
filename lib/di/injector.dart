import 'package:contacts/constants/api_config.dart';
import 'package:contacts/features/contacts/data/contacts_cache_service.dart';
import 'package:contacts/features/contacts/data/contacts_repository.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  final Dio dioClient = Dio(
    BaseOptions(
      baseUrl: APIConfig.baseUrl,
      headers: {"ApiKey": APIConfig.apiKey},
    ),
  );

  getIt.registerLazySingleton<Dio>(() => dioClient);
  getIt.registerLazySingleton<ContactsCacheRepository>(
    () => ContactsCacheRepositoryImpl(),
  );
  getIt.registerLazySingleton<ContactsRepository>(
    () => ContactsRepositoryImpl(dioClient: dioClient),
  );
}
