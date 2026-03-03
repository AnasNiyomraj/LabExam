// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ingredient_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IngredientResponseImpl _$$IngredientResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$IngredientResponseImpl(
      hasHarmful: json['hasHarmful'] as bool,
      harmfulList: (json['harmfulList'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      ecoImpact: json['ecoImpact'] as String? ?? '',
      safetyLevel: json['safetyLevel'] as String? ?? 'mild',
    );

Map<String, dynamic> _$$IngredientResponseImplToJson(
        _$IngredientResponseImpl instance) =>
    <String, dynamic>{
      'hasHarmful': instance.hasHarmful,
      'harmfulList': instance.harmfulList,
      'ecoImpact': instance.ecoImpact,
      'safetyLevel': instance.safetyLevel,
    };
