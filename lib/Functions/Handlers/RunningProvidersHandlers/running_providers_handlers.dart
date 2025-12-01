//
//
// import 'package:sharara_laravel_sdk/sharara_laravel_sdk.dart';
//
// typedef Tup = (String,LaravelPaginationProvider);
// final class RunningProvidersHandlers {
//
//   RunningProvidersHandlers._();
//   static final RunningProvidersHandlers instance = RunningProvidersHandlers._();
//   final Map<String,LaravelPaginationProvider> runningProviders  = {};
//
//   static (String,P) initNewProvider<P extends LaravelPaginationProvider>(P provider){
//     final (String,P) tup = (FunctionHelpers.generateUniqueString,provider);
//     instance.signNewProvider(tup);
//     return tup;
//   }
//   signNewProvider(Tup tup){
//     runningProviders[tup.$1] = tup.$2..init();
//   }
//   dispose(final List<Tup> ts){
//    for(final Tup tup in ts){
//      tup.$2.dispose();
//      runningProviders.remove(tup.$1);
//    }
//   }
//
//
//   updateAllProvidersWithModel<M>(final M model){
//     for(final provider in runningProviders.values){
//       if(provider.disposed || provider.notifierValue?.firstOrNull is! M)continue;
//        provider.updateModelsToLocalAndNotifier(model);
//     }
//   }
// }
//
//
