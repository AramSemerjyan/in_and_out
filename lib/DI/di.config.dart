// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:in_and_out_20_min_adventure/services/characters/characters_service.dart'
    as _i664;
import 'package:in_and_out_20_min_adventure/services/networking/api_service.dart'
    as _i718;
import 'package:in_and_out_20_min_adventure/services/networking/character_api_service.dart'
    as _i280;
import 'package:in_and_out_20_min_adventure/services/repo/characters_repo.dart'
    as _i152;
import 'package:in_and_out_20_min_adventure/services/storage/storage_service.dart'
    as _i529;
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
    gh.singleton<_i529.StorageServiceBase>(() => _i529.StorageService());
    gh.factory<_i718.ApiServiceBase>(() => _i718.ApiService());
    gh.factory<_i280.CharacterAPIService>(
      () => _i280.CharacterAPIServiceImpl(gh<_i718.ApiServiceBase>()),
    );
    gh.factory<_i152.CharactersRepo>(
      () => _i152.CharactersRepoImpl(gh<_i529.StorageServiceBase>()),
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
