import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../utility/utility.dart';

part 'app_param.freezed.dart';

part 'app_param.g.dart';

@freezed
class AppParamState with _$AppParamState {
  const factory AppParamState({@Default(0) int questionNum, @Default(0) int matchNum}) = _AppParamState;
}

@riverpod
class AppParam extends _$AppParam {
  final Utility utility = Utility();

  ///
  @override
  AppParamState build() => const AppParamState();

  ///
  void setQuestionNum() => state = state.copyWith(questionNum: state.questionNum + 1);

  ///
  void setMatchNum() => state = state.copyWith(matchNum: state.matchNum + 1);
}
