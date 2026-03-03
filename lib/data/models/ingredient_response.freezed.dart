// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ingredient_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IngredientResponse _$IngredientResponseFromJson(Map<String, dynamic> json) {
  return _IngredientResponse.fromJson(json);
}

/// @nodoc
mixin _$IngredientResponse {
  /// ผลการตรวจ: มีสารอันตรายหรือสารก่อแพ้หรือไม่
  bool get hasHarmful => throw _privateConstructorUsedError;

  /// รายการสารที่พบว่าเป็นปัญหา
  List<String> get harmfulList => throw _privateConstructorUsedError;

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  String get ecoImpact => throw _privateConstructorUsedError;

  /// ระดับความปลอดภัย: 'safe', 'mild', หรือ 'dangerous'
  String get safetyLevel => throw _privateConstructorUsedError;

  /// Serializes this IngredientResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IngredientResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngredientResponseCopyWith<IngredientResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngredientResponseCopyWith<$Res> {
  factory $IngredientResponseCopyWith(
          IngredientResponse value, $Res Function(IngredientResponse) then) =
      _$IngredientResponseCopyWithImpl<$Res, IngredientResponse>;
  @useResult
  $Res call(
      {bool hasHarmful,
      List<String> harmfulList,
      String ecoImpact,
      String safetyLevel});
}

/// @nodoc
class _$IngredientResponseCopyWithImpl<$Res, $Val extends IngredientResponse>
    implements $IngredientResponseCopyWith<$Res> {
  _$IngredientResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngredientResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasHarmful = null,
    Object? harmfulList = null,
    Object? ecoImpact = null,
    Object? safetyLevel = null,
  }) {
    return _then(_value.copyWith(
      hasHarmful: null == hasHarmful
          ? _value.hasHarmful
          : hasHarmful // ignore: cast_nullable_to_non_nullable
              as bool,
      harmfulList: null == harmfulList
          ? _value.harmfulList
          : harmfulList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      ecoImpact: null == ecoImpact
          ? _value.ecoImpact
          : ecoImpact // ignore: cast_nullable_to_non_nullable
              as String,
      safetyLevel: null == safetyLevel
          ? _value.safetyLevel
          : safetyLevel // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IngredientResponseImplCopyWith<$Res>
    implements $IngredientResponseCopyWith<$Res> {
  factory _$$IngredientResponseImplCopyWith(_$IngredientResponseImpl value,
          $Res Function(_$IngredientResponseImpl) then) =
      __$$IngredientResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool hasHarmful,
      List<String> harmfulList,
      String ecoImpact,
      String safetyLevel});
}

/// @nodoc
class __$$IngredientResponseImplCopyWithImpl<$Res>
    extends _$IngredientResponseCopyWithImpl<$Res, _$IngredientResponseImpl>
    implements _$$IngredientResponseImplCopyWith<$Res> {
  __$$IngredientResponseImplCopyWithImpl(_$IngredientResponseImpl _value,
      $Res Function(_$IngredientResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of IngredientResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasHarmful = null,
    Object? harmfulList = null,
    Object? ecoImpact = null,
    Object? safetyLevel = null,
  }) {
    return _then(_$IngredientResponseImpl(
      hasHarmful: null == hasHarmful
          ? _value.hasHarmful
          : hasHarmful // ignore: cast_nullable_to_non_nullable
              as bool,
      harmfulList: null == harmfulList
          ? _value._harmfulList
          : harmfulList // ignore: cast_nullable_to_non_nullable
              as List<String>,
      ecoImpact: null == ecoImpact
          ? _value.ecoImpact
          : ecoImpact // ignore: cast_nullable_to_non_nullable
              as String,
      safetyLevel: null == safetyLevel
          ? _value.safetyLevel
          : safetyLevel // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IngredientResponseImpl implements _IngredientResponse {
  const _$IngredientResponseImpl(
      {required this.hasHarmful,
      final List<String> harmfulList = const [],
      this.ecoImpact = '',
      this.safetyLevel = 'mild'})
      : _harmfulList = harmfulList;

  factory _$IngredientResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$IngredientResponseImplFromJson(json);

  /// ผลการตรวจ: มีสารอันตรายหรือสารก่อแพ้หรือไม่
  @override
  final bool hasHarmful;

  /// รายการสารที่พบว่าเป็นปัญหา
  final List<String> _harmfulList;

  /// รายการสารที่พบว่าเป็นปัญหา
  @override
  @JsonKey()
  List<String> get harmfulList {
    if (_harmfulList is EqualUnmodifiableListView) return _harmfulList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_harmfulList);
  }

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  @override
  @JsonKey()
  final String ecoImpact;

  /// ระดับความปลอดภัย: 'safe', 'mild', หรือ 'dangerous'
  @override
  @JsonKey()
  final String safetyLevel;

  @override
  String toString() {
    return 'IngredientResponse(hasHarmful: $hasHarmful, harmfulList: $harmfulList, ecoImpact: $ecoImpact, safetyLevel: $safetyLevel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngredientResponseImpl &&
            (identical(other.hasHarmful, hasHarmful) ||
                other.hasHarmful == hasHarmful) &&
            const DeepCollectionEquality()
                .equals(other._harmfulList, _harmfulList) &&
            (identical(other.ecoImpact, ecoImpact) ||
                other.ecoImpact == ecoImpact) &&
            (identical(other.safetyLevel, safetyLevel) ||
                other.safetyLevel == safetyLevel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      hasHarmful,
      const DeepCollectionEquality().hash(_harmfulList),
      ecoImpact,
      safetyLevel);

  /// Create a copy of IngredientResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngredientResponseImplCopyWith<_$IngredientResponseImpl> get copyWith =>
      __$$IngredientResponseImplCopyWithImpl<_$IngredientResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IngredientResponseImplToJson(
      this,
    );
  }
}

abstract class _IngredientResponse implements IngredientResponse {
  const factory _IngredientResponse(
      {required final bool hasHarmful,
      final List<String> harmfulList,
      final String ecoImpact,
      final String safetyLevel}) = _$IngredientResponseImpl;

  factory _IngredientResponse.fromJson(Map<String, dynamic> json) =
      _$IngredientResponseImpl.fromJson;

  /// ผลการตรวจ: มีสารอันตรายหรือสารก่อแพ้หรือไม่
  @override
  bool get hasHarmful;

  /// รายการสารที่พบว่าเป็นปัญหา
  @override
  List<String> get harmfulList;

  /// คำอธิบายผลกระทบต่อสิ่งแวดล้อม
  @override
  String get ecoImpact;

  /// ระดับความปลอดภัย: 'safe', 'mild', หรือ 'dangerous'
  @override
  String get safetyLevel;

  /// Create a copy of IngredientResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngredientResponseImplCopyWith<_$IngredientResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
