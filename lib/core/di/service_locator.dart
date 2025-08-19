import 'package:get_it/get_it.dart';
import 'package:objectbox/objectbox.dart';

import '../object_box/box_factory.dart';

final getIt = GetIt.instance;

void serviceLocator() async {
  final Store box = await BoxFactory.create();
  getIt.registerLazySingleton<Store>(() => box);
}
