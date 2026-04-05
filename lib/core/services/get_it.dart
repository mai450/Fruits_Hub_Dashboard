import 'package:fruits_hub_dashboard/core/repos/images_repo/images_repo.dart';
import 'package:fruits_hub_dashboard/core/repos/products_repo/products_repo.dart';
import 'package:fruits_hub_dashboard/core/services/firebase_services.dart';
import 'package:fruits_hub_dashboard/features/auth/data/repos/auth_repo_imple.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/repos/auth_repo.dart';
import 'package:fruits_hub_dashboard/features/orders/data/repos/orders_repo_imple.dart';
import 'package:fruits_hub_dashboard/features/orders/domain/repos/orders_repo.dart';
import 'package:get_it/get_it.dart';

import '../repos/images_repo/images_repo_imple.dart';
import '../repos/products_repo/products_repo_imple.dart';
import 'data_base_services.dart';
import 'firestore_services.dart';
import 'storage_services.dart';
import 'supabase_storage_services.dart';

final getIt = GetIt.instance;

void setupGetIt() {
  getIt.registerSingleton<StorageServices>(SupabaseStorageServices());
  getIt.registerSingleton<ImagesRepo>(
      ImagesRepoImple(storageServices: getIt.get<StorageServices>()));

  getIt.registerSingleton<FirebaseServices>(FirebaseServices());
  getIt.registerSingleton<DataBaseServices>(FirestoreServices());

  getIt.registerSingleton<AuthRepo>(AuthRepoImple(
      firebaseServices: getIt<FirebaseServices>(),
      dataBaseServices: getIt<DataBaseServices>()));
  getIt.registerSingleton<ProductsRepo>(
      ProductsRepoImple(databaseServices: getIt.get<DataBaseServices>()));

  getIt.registerSingleton<OrdersRepo>(
      OrdersRepoImple(dataBaseServices: getIt.get<DataBaseServices>()));
}
