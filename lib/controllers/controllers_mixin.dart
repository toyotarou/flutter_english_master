import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_param/app_param.dart';
import 'english_word/english_word.dart';

mixin ControllersMixin<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  //==========================================//

  AppParamState get appParamState => ref.watch(appParamProvider);

  AppParam get appParamNotifier => ref.read(appParamProvider.notifier);

  //==========================================//

  //==========================================//
  EnglishWordState get englishWordState => ref.watch(englishWordProvider);

  EnglishWord get englishWordNotifier => ref.read(englishWordProvider.notifier);

  //==========================================//
}
