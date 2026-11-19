// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:vorapicks/app/config/app_config.dart' as _i757;
import 'package:vorapicks/app/injection.dart' as _i609;
import 'package:vorapicks/core/services/api/api_client.dart' as _i187;
import 'package:vorapicks/core/services/app_storage_service.dart' as _i489;
import 'package:vorapicks/core/services/session/session_manager.dart' as _i847;
import 'package:vorapicks/core/services/session/session_manager_impl.dart'
    as _i201;
import 'package:vorapicks/features/activity_feed/repo/activity_feed_repo.dart'
    as _i275;
import 'package:vorapicks/features/activity_feed/repo/activity_feed_repo_impl.dart'
    as _i458;
import 'package:vorapicks/features/auth/repo/auth_repo.dart' as _i174;
import 'package:vorapicks/features/auth/repo/auth_repo_impl.dart' as _i696;
import 'package:vorapicks/features/cart/repo/cart_repo.dart' as _i797;
import 'package:vorapicks/features/cart/repo/cart_repo_impl.dart' as _i477;
import 'package:vorapicks/features/catalog/repo/catalog_repo.dart' as _i266;
import 'package:vorapicks/features/catalog/repo/catalog_repo_impl.dart'
    as _i821;
import 'package:vorapicks/features/checkout/repo/checkout_repo.dart' as _i891;
import 'package:vorapicks/features/checkout/repo/checkout_repo_impl.dart'
    as _i405;
import 'package:vorapicks/features/dashboard/repo/dashboard_repo.dart' as _i61;
import 'package:vorapicks/features/dashboard/repo/dashboard_repo_impl.dart'
    as _i28;
import 'package:vorapicks/features/messages/repo/messages_repo.dart' as _i1028;
import 'package:vorapicks/features/messages/repo/messages_repo_impl.dart'
    as _i1063;
import 'package:vorapicks/features/notes_board/repo/notes_board_repo.dart'
    as _i698;
import 'package:vorapicks/features/notes_board/repo/notes_board_repo_impl.dart'
    as _i664;
import 'package:vorapicks/features/orders/repo/orders_repo.dart' as _i811;
import 'package:vorapicks/features/orders/repo/orders_repo_impl.dart' as _i158;
import 'package:vorapicks/features/profile/repo/profile_repo.dart' as _i559;
import 'package:vorapicks/features/profile/repo/profile_repo_impl.dart' as _i62;
import 'package:vorapicks/features/restaurants/repo/restaurants_repo.dart'
    as _i23;
import 'package:vorapicks/features/restaurants/repo/restaurants_repo_impl.dart'
    as _i775;
import 'package:vorapicks/features/settings/repo/settings_repo.dart' as _i193;
import 'package:vorapicks/features/settings/repo/settings_repo_impl.dart'
    as _i213;
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart' as _i459;
import 'package:vorapicks/features/wallet/repo/wallet_repo_impl.dart' as _i502;
import 'package:vorapicks/features/wishlist/repo/wishlist_repo.dart' as _i542;
import 'package:vorapicks/features/wishlist/repo/wishlist_repo_impl.dart'
    as _i625;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i757.AppConfig>(() => registerModule.appConfig());
    gh.lazySingleton<_i61.DashboardRepository>(
      () => _i28.DashboardRepositoryImpl(),
    );
    gh.lazySingleton<_i193.SettingsRepository>(
      () => _i213.SettingsRepositoryImpl(),
    );
    gh.lazySingleton<_i891.CheckoutRepository>(
      () => _i405.CheckoutRepositoryImpl(),
    );
    gh.lazySingleton<_i847.SessionManager>(() => _i201.SessionManagerImpl());
    gh.lazySingleton<_i361.Dio>(
      () =>
          registerModule.dio(gh<_i757.AppConfig>(), gh<_i847.SessionManager>()),
    );
    gh.lazySingleton<_i275.ActivityFeedRepository>(
      () => _i458.ActivityFeedRepositoryImpl(),
    );
    gh.lazySingleton<_i698.NotesBoardRepository>(
      () => _i664.NotesBoardRepositoryImpl(),
    );
    gh.lazySingleton<_i1028.MessagesRepository>(
      () => _i1063.MessagesRepositoryImpl(),
    );
    gh.lazySingleton<_i23.RestaurantsRepository>(
      () => _i775.RestaurantsRepositoryImpl(),
    );
    gh.lazySingleton<_i559.ProfileRepository>(
      () => _i62.ProfileRepositoryImpl(),
    );
    gh.lazySingleton<_i489.AppStorageService>(
      () => _i489.AppStorageServiceImpl(),
    );
    gh.lazySingleton<_i811.OrdersRepository>(
      () => _i158.OrdersRepositoryImpl(),
    );
    gh.lazySingleton<_i266.CatalogRepository>(
      () => _i821.CatalogRepositoryImpl(),
    );
    gh.lazySingleton<_i459.WalletRepository>(
      () => _i502.WalletRepositoryImpl(),
    );
    gh.lazySingleton<_i797.CartRepository>(() => _i477.CartRepositoryImpl());
    gh.lazySingleton<_i542.WishlistRepository>(
      () => _i625.WishlistRepositoryImpl(gh<_i266.CatalogRepository>()),
    );
    gh.lazySingleton<_i187.ApiClient>(() => _i187.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i174.AuthRepository>(
      () => _i696.AuthRepositoryImpl(gh<_i489.AppStorageService>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i609.RegisterModule {}
