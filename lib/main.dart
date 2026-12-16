import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:evently/core/theme/app_theme.dart';
import 'package:evently/firebase_options.dart';
import 'package:evently/ui/forgetPassword/forgetpassword_screens.dart';
import 'package:evently/ui/home/home_screens.dart';
import 'package:evently/ui/login/login_screens.dart';
import 'package:evently/ui/manage_event/manage_event_screens.dart';
import 'package:evently/ui/onboarding/onboarding_screens.dart';
import 'package:evently/ui/register/register_screens.dart';
import 'package:evently/ui/setup/setup_screens.dart';
import 'package:evently/ui/splash/splash_screens.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppConfigProvider>(
      create: (context) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, Provider, _) => MaterialApp(
          themeMode: Provider.themeMode,
          theme: AppTheme(LightColors()).theme,
          darkTheme: AppTheme(DarkColors()).theme,
          localizationsDelegates: [
            AppLocalizations.delegate, // Add this line
            ...GlobalMaterialLocalizations.delegates,
          ],
          locale: Locale(Provider.locale),
          supportedLocales: AppLocalizations.supportedLocales,
          routes: {
            AppRoutes.splash: (_) => SplashScreens(),
            AppRoutes.setup: (_) => SetupScreens(),
            AppRoutes.login: (_) => LoginScreens(),
            AppRoutes.register: (_) => RegisterScreen(),
            AppRoutes.forget_password: (_) => ForgetPasswordScreen(),
            AppRoutes.home: (_) => HomeScreens(),
            AppRoutes.manageEvents: (_) => ManageEventScreens(),
            AppRoutes.onBoarding: (_) => OnboardingScreen(),
          },
          initialRoute: AppRoutes.splash,
        ),
      ),
    );
  }
}
