import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:local_auth/local_auth.dart';

import 'core/network/dio_client.dart';
import 'core/services/biometric_service.dart';
import 'core/services/device_info_service.dart';
import 'core/services/firebase_bootstrap.dart';
import 'core/services/firestore_service.dart';
import 'core/services/preferences_service.dart';
import 'data/datasources/auth_remote_data_source.dart';
import 'data/datasources/favourites_remote_data_source.dart';
import 'data/datasources/meal_data_source_factory.dart';
import 'data/datasources/meal_local_data_source.dart';
import 'data/datasources/meal_remote_data_source.dart';
import 'data/datasources/order_remote_data_source.dart';
import 'data/datasources/profile_remote_data_source.dart';
import 'data/datasources/vendor_local_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/favourites_repository_impl.dart';
import 'data/repositories/meal_repository_impl.dart';
import 'data/repositories/order_repository_impl.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/favourites_repository.dart';
import 'domain/repositories/meal_repository.dart';
import 'domain/repositories/order_repository.dart';
import 'domain/repositories/profile_repository.dart';
import 'domain/services/payment/card_payment.dart';
import 'domain/services/payment/cash_payment.dart';
import 'domain/services/payment/payment_method.dart';
import 'domain/usecases/get_cached_meals_usecase.dart';
import 'domain/usecases/get_meals_usecase.dart';
import 'domain/usecases/place_order_usecase.dart';
import 'domain/usecases/sign_in_usecase.dart';
import 'domain/usecases/sign_out_usecase.dart';
import 'domain/usecases/sign_up_usecase.dart';
import 'domain/usecases/toggle_favourite_usecase.dart';
import 'domain/usecases/update_profile_photo_usecase.dart';
import 'domain/usecases/watch_auth_state_usecase.dart';
import 'domain/usecases/watch_favourites_usecase.dart';
import 'domain/usecases/watch_orders_usecase.dart';
import 'domain/usecases/watch_profile_usecase.dart';

/// The single service locator for the whole app.
final GetIt getIt = GetIt.instance;

/// Wires every layer together once, at start-up.
///
/// Registration order follows the dependency direction: services, then data
/// sources, then repositories, then use cases.
Future<void> configureDependencies() async {
  // --- Services -------------------------------------------------------------
  final PreferencesService preferences = await PreferencesService.create();
  getIt
    ..registerSingleton<PreferencesService>(preferences)
    ..registerLazySingleton<DioClient>(() => DioClient.instance)
    ..registerLazySingleton<FirestoreService>(() => FirestoreService.instance)
    ..registerLazySingleton<BiometricService>(
      () => BiometricService(LocalAuthentication()),
    )
    ..registerLazySingleton<DeviceInfoService>(
      () => DeviceInfoService(DeviceInfoPlugin()),
    );

  // --- Data sources ---------------------------------------------------------
  getIt
    ..registerLazySingleton<MealRemoteDataSource>(
      () => MealRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<MealLocalDataSource>(
      () => MealLocalDataSource(getIt()),
    )
    ..registerLazySingleton<MealDataSourceFactory>(
      () => MealDataSourceFactory(remote: getIt(), cache: getIt()),
    )
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSource(
        auth: FirebaseBootstrap.isReady ? FirebaseAuth.instance : null,
      ),
    )
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<FavouritesRemoteDataSource>(
      () => FavouritesRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<OrderRemoteDataSource>(
      () => OrderRemoteDataSource(getIt()),
    )
    ..registerLazySingleton<VendorLocalDataSource>(
      () => const VendorLocalDataSource(),
    );

  // --- Repositories ---------------------------------------------------------
  getIt
    ..registerLazySingleton<MealRepository>(
      () => MealRepositoryImpl(factory: getIt(), cache: getIt()),
    )
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(getIt()))
    ..registerLazySingleton<FavouritesRepository>(
      () => FavouritesRepositoryImpl(getIt()),
    )
    ..registerLazySingleton<OrderRepository>(() => OrderRepositoryImpl(getIt()))
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(getIt()),
    );

  // --- Payment strategies ---------------------------------------------------
  // SOLID: the checkout asks for the abstraction, so a new method is a new
  // class registered here. CardPayment receives the authorisation callback;
  // this build approves the amount so the order flow can be demonstrated, and
  // it is the one line to replace with the real gateway call.
  getIt.registerLazySingleton<List<PaymentMethod>>(
    () => <PaymentMethod>[
      const CashPayment(),
      CardPayment(authorize: (double amount) async => amount > 0),
    ],
  );

  // --- Use cases ------------------------------------------------------------
  getIt
    ..registerLazySingleton<GetMealsUseCase>(() => GetMealsUseCase(getIt()))
    ..registerLazySingleton<GetCachedMealsUseCase>(
      () => GetCachedMealsUseCase(getIt()),
    )
    ..registerLazySingleton<SignInUseCase>(() => SignInUseCase(getIt()))
    ..registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(getIt()))
    ..registerLazySingleton<SignOutUseCase>(() => SignOutUseCase(getIt()))
    ..registerLazySingleton<WatchAuthStateUseCase>(
      () => WatchAuthStateUseCase(getIt()),
    )
    ..registerLazySingleton<WatchFavouritesUseCase>(
      () => WatchFavouritesUseCase(getIt()),
    )
    ..registerLazySingleton<ToggleFavouriteUseCase>(
      () => ToggleFavouriteUseCase(getIt()),
    )
    ..registerLazySingleton<PlaceOrderUseCase>(() => PlaceOrderUseCase(getIt()))
    ..registerLazySingleton<WatchOrdersUseCase>(
      () => WatchOrdersUseCase(getIt()),
    )
    ..registerLazySingleton<WatchProfileUseCase>(
      () => WatchProfileUseCase(getIt()),
    )
    ..registerLazySingleton<UpdateProfilePhotoUseCase>(
      () => UpdateProfilePhotoUseCase(getIt()),
    );
}
