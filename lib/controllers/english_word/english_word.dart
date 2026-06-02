import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/http/client.dart';
import '../../data/http/path.dart';
import '../../extensions/extensions.dart';
import '../../model/english_word_model.dart';
import '../../utility/utility.dart';

part 'english_word.freezed.dart';

part 'english_word.g.dart';

@freezed
class EnglishWordState with _$EnglishWordState {
  const factory EnglishWordState({
    @Default(<EnglishWordModel>[]) List<EnglishWordModel> englishWordList,

    @Default(<String, List<EnglishWordModel>>{}) Map<String, List<EnglishWordModel>> englishWordMap,
  }) = _EnglishWordState;
}

@riverpod
class EnglishWord extends _$EnglishWord {
  final Utility utility = Utility();

  ///
  @override
  EnglishWordState build() => const EnglishWordState();

  //============================================== api

  ///
  Future<EnglishWordState> fetchAllEnglishWordData() async {
    final HttpClient client = ref.read(httpClientProvider);

    try {
      final List<EnglishWordModel> list = <EnglishWordModel>[];

      final Map<String, List<EnglishWordModel>> map = <String, List<EnglishWordModel>>{};

      // ignore: always_specify_types
      await client.get(path: APIPath.getAllEnglishWords).then((value) {
        // ignore: avoid_dynamic_calls
        for (int i = 0; i < value['data'].length.toString().toInt(); i++) {
          // ignore: avoid_dynamic_calls
          final EnglishWordModel val = EnglishWordModel.fromJson(value['data'][i] as Map<String, dynamic>);

          list.add(val);

          (map[val.grade] ??= <EnglishWordModel>[]).add(val);
        }
      });

      return state.copyWith(englishWordList: list, englishWordMap: map);
    } catch (e) {
      utility.showError('予期せぬエラーが発生しました');
      rethrow; // これにより呼び出し元でキャッチできる
    }
  }

  ///
  Future<void> getAllEnglishWordData() async {
    try {
      final EnglishWordState newState = await fetchAllEnglishWordData();

      state = newState;
    } catch (_) {}
  }

  //============================================== api
}
