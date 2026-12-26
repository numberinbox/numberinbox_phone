import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:numberinbox_phone/numberinbox_phone.dart';

const _error = 'Not valid there';

void main() {
  String? result;
  late bool ended;

  Future<void> open(
    WidgetTester tester,
    String number, {
    String? name,
  }) async {
    result = null;
    ended = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await resolvePhoneNumber(
                  context,
                  number,
                  name: name,
                  errorText: _error,
                );
                ended = true;
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String code, String search) async {
    await tester.enterText(find.byKey(const Key('country_search')), search);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key('country_$code')));
    await tester.pumpAndSettle();
  }

  testWidgets('shows the number and name with no country preselected', (
    tester,
  ) async {
    await open(tester, ' 081 234 5678 ', name: 'Sara');
    expect(find.text('081 234 5678'), findsOneWidget);
    expect(find.text('Sara'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
  });

  testWidgets('the right country gives the full number', (tester) async {
    await open(tester, '0812345678');
    await choose(tester, 'TH', 'Thailand');
    expect(result, '+66812345678');
    expect(find.byType(CountryPickerSheet), findsNothing);
  });

  testWidgets('a wrong country keeps the picker open with the error', (
    tester,
  ) async {
    await open(tester, '0812345678');
    await choose(tester, 'US', 'United States');
    expect(find.text(_error), findsOneWidget);
    expect(find.byType(CountryPickerSheet), findsOneWidget);
    expect(ended, isFalse);

    await choose(tester, 'TH', 'Thailand');
    expect(result, '+66812345678');
  });

  testWidgets('closing the picker gives nothing', (tester) async {
    await open(tester, '0812345678');
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(ended, isTrue);
    expect(result, isNull);
  });

  testWidgets('an empty number opens nothing', (tester) async {
    await open(tester, '   ');
    expect(find.byType(CountryPickerSheet), findsNothing);
    expect(ended, isTrue);
    expect(result, isNull);
  });
}
