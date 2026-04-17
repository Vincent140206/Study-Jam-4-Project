import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/task_repository.dart';
import '../../presentation/bloc/auth_cubit.dart';
import '../../presentation/bloc/task_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Firebase instances
  getIt.registerLazySingleton<FirebaseFirestore>(
    () => FirebaseFirestore.instance,
  );
  getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(auth: getIt<FirebaseAuth>()),
  );
  getIt.registerLazySingleton<TaskRepository>(
    () => TaskRepository(firestore: getIt<FirebaseFirestore>()),
  );

  // Cubits
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt<AuthRepository>()));
  getIt.registerFactory<TaskCubit>(() => TaskCubit(getIt<TaskRepository>()));
}
