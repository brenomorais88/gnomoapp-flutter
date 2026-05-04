import 'package:json_annotation/json_annotation.dart';

import '../../../financial/domain/entities/account_occurrence.dart';

part 'account_occurrence_model.g.dart';

@JsonSerializable()
class AccountOccurrenceModel {
  const AccountOccurrenceModel({
    required this.id,
    required this.accountId,
    required this.titleSnapshot,
    required this.valueSnapshot,
    required this.dueDate,
    required this.status,
  });

  final String id;
  final String accountId;
  final String titleSnapshot;
  final double valueSnapshot;
  final DateTime dueDate;
  @JsonKey(fromJson: _statusFromJson, toJson: _statusToJson)
  final AccountOccurrenceStatus status;

  factory AccountOccurrenceModel.fromJson(Map<String, dynamic> json) =>
      _$AccountOccurrenceModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountOccurrenceModelToJson(this);

  AccountOccurrence toEntity() {
    return AccountOccurrence(
      id: id,
      accountId: accountId,
      titleSnapshot: titleSnapshot,
      valueSnapshot: valueSnapshot,
      dueDate: dueDate,
      status: status,
    );
  }

  static AccountOccurrenceStatus _statusFromJson(String value) {
    final normalized = value.toUpperCase();
    return switch (normalized) {
      'PENDING' => AccountOccurrenceStatus.pending,
      'PAID' => AccountOccurrenceStatus.paid,
      _ => throw ArgumentError('Invalid occurrence status: $value'),
    };
  }

  static String _statusToJson(AccountOccurrenceStatus status) {
    return switch (status) {
      AccountOccurrenceStatus.pending => 'PENDING',
      AccountOccurrenceStatus.paid => 'PAID',
    };
  }
}
