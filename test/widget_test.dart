// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:contas_app/app/app.dart';
import 'package:contas_app/features/financial/domain/entities/account_occurrence.dart';
import 'package:contas_app/features/home/presentation/providers/home_providers.dart';

void main() {
  testWidgets('renders HomePage', (WidgetTester tester) async {
    final fakeOccurrence = AccountOccurrence(
      id: '1',
      accountId: 'account-1',
      titleSnapshot: 'Internet Bill',
      valueSnapshot: 129.9,
      dueDate: DateTime(2026, 5, 10),
      status: AccountOccurrenceStatus.pending,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          homeOccurrencesProvider.overrideWith((ref) async => [fakeOccurrence]),
        ],
        child: const ContasApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Contas App'), findsOneWidget);
    expect(find.text('Internet Bill'), findsOneWidget);
  });
}
