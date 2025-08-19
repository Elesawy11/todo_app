import 'package:objectbox/objectbox.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

import '../../objectbox.g.dart';

class BoxFactory {
  BoxFactory._();
  static Store? _store;

  static Future<Store> create() async {
    if (_store != null) return _store!;

    final dir = await getApplicationDocumentsDirectory();
    _store = Store(getObjectBoxModel(), directory: join(dir.path, "todoBox"));

    return _store!;
  }
}
