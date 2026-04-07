// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Mon App';

  @override
  String get helloWorld => 'Bonjour le monde!';

  @override
  String welcomeUser(Object userName) {
    return 'Bienvenue, $userName!';
  }

  @override
  String get garbageOut => 'Sortie des déchets...';

  @override
  String get garbageOutOnly => 'Sortie des déchets';

  @override
  String get getStarted => 'Commencer';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get email => 'Email';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get password => 'Mot de passe';

  @override
  String get selectRole => 'Sélectionnez un rôle';

  @override
  String get household => 'Ménage';

  @override
  String get business => 'Entreprise';

  @override
  String get agreeTerms => 'J’accepte les termes et conditions';

  @override
  String get continueWith => 'Continuer avec ...';

  @override
  String get alreadyAccount => 'Vous avez déjà un compte ? ';

  @override
  String get logIn => 'Se connecter';

  @override
  String get forGarbageOut => ' pour Garbage Out';

  @override
  String get readMore => 'Lire la suite';

  @override
  String get rememberMe => 'Se souvenir de moi';

  @override
  String get areYouNewHere => 'Êtes-vous nouveau ici ?';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';
}
