import 'package:diacare/domain/app_data_source.dart';
import 'package:diacare/domain/inputs/inputs.dart';
import 'package:diacare/l10n/app_localizations.dart';
import 'package:diacare/pages/login.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

class MockAppDataSource extends Mock implements AppDataSource {}

class FakeLoginInput extends Fake implements LoginInput {}

/// Hands the tests an already loaded [AppLocalizations]. The real delegate reads
/// the translation JSON through the asset bundle, which cannot finish inside the
/// fake-async zone of a widget test.
class PreloadedLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const PreloadedLocalizationsDelegate(this.localizations);

  final AppLocalizations localizations;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(localizations);

  @override
  bool shouldReload(PreloadedLocalizationsDelegate old) => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAppDataSource dataSource;
  late AppLocalizations l10n;

  setUpAll(() async {
    registerFallbackValue(FakeLoginInput());
    l10n = AppLocalizations(const Locale('en'));
    await l10n.load();
  });

  setUp(() {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<AppDataSource>()) {
      getIt.unregister<AppDataSource>();
    }
    dataSource = MockAppDataSource();
    getIt.registerSingleton<AppDataSource>(dataSource);
  });

  tearDown(() {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<AppDataSource>()) {
      getIt.unregister<AppDataSource>();
    }
  });

  Future<void> pumpLogin(WidgetTester tester) async {
    tester.view.physicalSize = const Size(900, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: [
          PreloadedLocalizationsDelegate(l10n),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: const LoginScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder loginButton() => find.widgetWithText(ElevatedButton, l10n.login);

  Future<void> fillForm(WidgetTester tester,
      {String email = 'user@example.com', String password = 'password123'}) async {
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), email);
    await tester.enterText(fields.at(1), password);
    await tester.pump();
  }

  group('LoginScreen', () {
    testWidgets('shows an email field and a password field', (tester) async {
      await pumpLogin(tester);

      expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('hides the password while typing', (tester) async {
      await pumpLogin(tester);

      final obscured = find.byWidgetPredicate(
        (widget) => widget is TextField && widget.obscureText,
      );
      expect(obscured, findsOneWidget);
    });

    testWidgets('shows a login button', (tester) async {
      await pumpLogin(tester);

      expect(loginButton(), findsOneWidget);
    });

    testWidgets('asks for the email and password when both are empty',
        (tester) async {
      await pumpLogin(tester);

      await tester.tap(loginButton());
      await tester.pumpAndSettle();

      expect(find.text(l10n.emailRequired), findsOneWidget);
      expect(find.text(l10n.passwordRequired), findsOneWidget);
      verifyNever(() => dataSource.login(any()));
    });

    testWidgets('rejects an email address without an @', (tester) async {
      await pumpLogin(tester);

      await fillForm(tester, email: 'not-an-email');
      await tester.tap(loginButton());
      await tester.pumpAndSettle();

      expect(find.text(l10n.invalidEmail), findsOneWidget);
      verifyNever(() => dataSource.login(any()));
    });

    testWidgets('shows an error when the credentials are wrong',
        (tester) async {
      when(() => dataSource.login(any())).thenAnswer((_) async => null);
      await pumpLogin(tester);

      await fillForm(tester);
      await tester.tap(loginButton());
      await tester.pumpAndSettle();

      verify(() => dataSource.login(any())).called(1);
      expect(find.text(l10n.invalidCredentials), findsOneWidget);
    });

    testWidgets('reports an unexpected failure in a snack bar', (tester) async {
      when(() => dataSource.login(any())).thenThrow(Exception('network down'));
      await pumpLogin(tester);

      await fillForm(tester);
      await tester.tap(loginButton());
      await tester.pumpAndSettle();

      expect(find.textContaining('Login failed'), findsOneWidget);
    });
  });
}
