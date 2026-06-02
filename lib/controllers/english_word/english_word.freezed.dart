// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'english_word.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EnglishWordState {
  List<EnglishWordModel> get englishWordList =>
      throw _privateConstructorUsedError;
  Map<String, List<EnglishWordModel>> get englishWordMap =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EnglishWordStateCopyWith<EnglishWordState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EnglishWordStateCopyWith<$Res> {
  factory $EnglishWordStateCopyWith(
          EnglishWordState value, $Res Function(EnglishWordState) then) =
      _$EnglishWordStateCopyWithImpl<$Res, EnglishWordState>;
  @useResult
  $Res call(
      {List<EnglishWordModel> englishWordList,
      Map<String, List<EnglishWordModel>> englishWordMap});
}

/// @nodoc
class _$EnglishWordStateCopyWithImpl<$Res, $Val extends EnglishWordState>
    implements $EnglishWordStateCopyWith<$Res> {
  _$EnglishWordStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? englishWordList = null,
    Object? englishWordMap = null,
  }) {
    return _then(_value.copyWith(
      englishWordList: null == englishWordList
          ? _value.englishWordList
          : englishWordList // ignore: cast_nullable_to_non_nullable
              as List<EnglishWordModel>,
      englishWordMap: null == englishWordMap
          ? _value.englishWordMap
          : englishWordMap // ignore: cast_nullable_to_non_nullable
              as Map<String, List<EnglishWordModel>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EnglishWordStateImplCopyWith<$Res>
    implements $EnglishWordStateCopyWith<$Res> {
  factory _$$EnglishWordStateImplCopyWith(_$EnglishWordStateImpl value,
          $Res Function(_$EnglishWordStateImpl) then) =
      __$$EnglishWordStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<EnglishWordModel> englishWordList,
      Map<String, List<EnglishWordModel>> englishWordMap});
}

/// @nodoc
class __$$EnglishWordStateImplCopyWithImpl<$Res>
    extends _$EnglishWordStateCopyWithImpl<$Res, _$EnglishWordStateImpl>
    implements _$$EnglishWordStateImplCopyWith<$Res> {
  __$$EnglishWordStateImplCopyWithImpl(_$EnglishWordStateImpl _value,
      $Res Function(_$EnglishWordStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? englishWordList = null,
    Object? englishWordMap = null,
  }) {
    return _then(_$EnglishWordStateImpl(
      englishWordList: null == englishWordList
          ? _value._englishWordList
          : englishWordList // ignore: cast_nullable_to_non_nullable
              as List<EnglishWordModel>,
      englishWordMap: null == englishWordMap
          ? _value._englishWordMap
          : englishWordMap // ignore: cast_nullable_to_non_nullable
              as Map<String, List<EnglishWordModel>>,
    ));
  }
}

/// @nodoc

class _$EnglishWordStateImpl implements _EnglishWordState {
  const _$EnglishWordStateImpl(
      {final List<EnglishWordModel> englishWordList =
          const <EnglishWordModel>[],
      final Map<String, List<EnglishWordModel>> englishWordMap =
          const <String, List<EnglishWordModel>>{}})
      : _englishWordList = englishWordList,
        _englishWordMap = englishWordMap;

  final List<EnglishWordModel> _englishWordList;
  @override
  @JsonKey()
  List<EnglishWordModel> get englishWordList {
    if (_englishWordList is EqualUnmodifiableListView) return _englishWordList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_englishWordList);
  }

  final Map<String, List<EnglishWordModel>> _englishWordMap;
  @override
  @JsonKey()
  Map<String, List<EnglishWordModel>> get englishWordMap {
    if (_englishWordMap is EqualUnmodifiableMapView) return _englishWordMap;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_englishWordMap);
  }

  @override
  String toString() {
    return 'EnglishWordState(englishWordList: $englishWordList, englishWordMap: $englishWordMap)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EnglishWordStateImpl &&
            const DeepCollectionEquality()
                .equals(other._englishWordList, _englishWordList) &&
            const DeepCollectionEquality()
                .equals(other._englishWordMap, _englishWordMap));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_englishWordList),
      const DeepCollectionEquality().hash(_englishWordMap));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EnglishWordStateImplCopyWith<_$EnglishWordStateImpl> get copyWith =>
      __$$EnglishWordStateImplCopyWithImpl<_$EnglishWordStateImpl>(
          this, _$identity);
}

abstract class _EnglishWordState implements EnglishWordState {
  const factory _EnglishWordState(
          {final List<EnglishWordModel> englishWordList,
          final Map<String, List<EnglishWordModel>> englishWordMap}) =
      _$EnglishWordStateImpl;

  @override
  List<EnglishWordModel> get englishWordList;
  @override
  Map<String, List<EnglishWordModel>> get englishWordMap;
  @override
  @JsonKey(ignore: true)
  _$$EnglishWordStateImplCopyWith<_$EnglishWordStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
