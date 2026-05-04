// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_occurrence_model.dart';

AccountOccurrenceModel _$AccountOccurrenceModelFromJson(
  Map<String, dynamic> json,
) => AccountOccurrenceModel(
  id: json['id'] as String,
  accountId: json['accountId'] as String,
  titleSnapshot: json['titleSnapshot'] as String,
  valueSnapshot: (json['valueSnapshot'] as num).toDouble(),
  dueDate: DateTime.parse(json['dueDate'] as String),
  status: AccountOccurrenceModel._statusFromJson(json['status'] as String),
);

Map<String, dynamic> _$AccountOccurrenceModelToJson(
  AccountOccurrenceModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'accountId': instance.accountId,
  'titleSnapshot': instance.titleSnapshot,
  'valueSnapshot': instance.valueSnapshot,
  'dueDate': instance.dueDate.toIso8601String(),
  'status': AccountOccurrenceModel._statusToJson(instance.status),
};
