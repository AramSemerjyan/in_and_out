// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:in_and_out_20_min_adventure/app/locale_notifier.dart' as _i283;
import 'package:in_and_out_20_min_adventure/app/theme_notifier.dart' as _i452;
import 'package:in_and_out_20_min_adventure/services/characters/characters_service.dart'
    as _i664;
import 'package:in_and_out_20_min_adventure/services/networking/api_service.dart'
    as _i718;
import 'package:in_and_out_20_min_adventure/services/networking/character_api_service.dart'
    as _i280;
import 'package:in_and_out_20_min_adventure/services/repo/app_config_prefs_service.dart'
    as _i1054;
import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart'
    as _i152;
import 'package:in_and_out_20_min_adventure/services/repo/shared_prefs_storage_service.dart'
    as _i263;
import 'package:in_and_out_20_min_adventure/services/repo/storage_service.dart'
    as _i1034;
import 'package:in_and_out_20_min_adventure/UI/Pages/favorite/favorite_vm.dart'
    as _i981;
import 'package:in_and_out_20_min_adventure/UI/Pages/home/home_page_vm.dart'
    as _i335;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i263.SharedPrefsStorageBase>(
      () => _i263.SharedPrefsStorage(),
    );
    gh.singleton<_i1034.StorageServiceBase>(() => _i1034.StorageService());
    gh.factory<_i718.ApiServiceBase>(() => _i718.ApiService());
    gh.factory<_i280.CharacterAPIService>(
      () => _i280.CharacterAPIServiceImpl(gh<_i718.ApiServiceBase>()),
    );
    gh.factory<_i152.CharactersRepo>(
      () => _i152.CharactersRepoImpl(gh<_i1034.StorageServiceBase>()),
    );
    gh.factory<_i1054.AppConfigPrefsService>(
      () =>
          _i1054.AppConfigPrefsServiceImpl(gh<_i263.SharedPrefsStorageBase>()),
    );
    gh.factory<_i283.LocaleNotifier>(
      () => _i283.LocaleNotifier(gh<_i1054.AppConfigPrefsService>()),
    );
    gh.factory<_i452.ThemeNotifier>(
      () => _i452.ThemeNotifier(gh<_i1054.AppConfigPrefsService>()),
    );
    gh.factory<_i981.FavoriteVM>(
      () => _i981.FavoriteVMImpl(gh<_i152.CharactersRepo>()),
    );
    gh.factory<_i664.CharactersService>(
      () => _i664.CharactersServiceImpl(
        gh<_i280.CharacterAPIService>(),
        gh<_i152.CharactersRepo>(),
      ),
    );
    gh.factory<_i335.HomePageVM>(
      () => _i335.HomePageVMImpl(gh<_i664.CharactersService>()),
    );
    return this;
  }
}
