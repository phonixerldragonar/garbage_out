// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'My App';

  @override
  String get helloWorld => 'Hello World!';

  @override
  String welcomeUser(Object userName) {
    return 'Welcome, $userName!';
  }

  @override
  String get garbageOut => 'Garbage out...';

  @override
  String get garbageOutOnly => 'Garbage out';

  @override
  String get getStarted => 'Get Started';

  @override
  String get signUp => 'Sign Up';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get email => 'Email';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get password => 'Password';

  @override
  String get selectRole => 'Select A Role';

  @override
  String get household => 'Household';

  @override
  String get business => 'Business';

  @override
  String get agreeTerms => 'I agree to the terms and conditions';

  @override
  String get continueWith => 'Continue with ...';

  @override
  String get alreadyAccount => 'Already have an account? ';

  @override
  String get logIn => 'Log In';

  @override
  String get forGarbageOut => ' for Garbage Out';

  @override
  String get readMore => 'Read More';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get areYouNewHere => 'Are you new here? ';

  @override
  String get forgotPassword => 'Forgot password?';
}
