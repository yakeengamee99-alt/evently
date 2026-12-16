import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SetupScreens extends StatefulWidget {
  const SetupScreens({super.key});

  @override
  State<SetupScreens> createState() => _SetupScreensState();
}

class _SetupScreensState extends State<SetupScreens> {
  bool isEnglish = true;

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: Directionality(
        textDirection: .ltr,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/Evently_${provider.isDark ? "dark" : "light"}.png",
                    width: context.width * 0.4,
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    "assets/images/setup_${provider.isDark ? "dark" : "light"}.png",
                    height: double.infinity,
                  ),
                ),
                Text(
                  localizations.personalizeYourExperience,
                  style: context.titleMedium,
                ),
                Text(localizations.setupDescription, style: context.bodyLarge),
                Row(
                  children: [
                    Text(localizations.language, style: context.labelMedium),
                    const Spacer(),
                    _selectionChip(
                      isSelected: provider.isEnglish,
                      onTap: () {
                        provider.changeLanguage("en");
                      },
                      context: context,
                      child: Text(
                        localizations.english,
                        style: context.labelMedium?.copyWith(
                          color: provider.isEnglish
                              ? Colors.white
                              : provider.isDark
                              ? context.colors.primary
                              : Colors.white,
                        ),
                      ),
                    ),
                    8.horizontalSpacing,
                    _selectionChip(
                      isSelected: !provider.isEnglish,
                      onTap: () {
                        provider.changeLanguage("ar");
                      },
                      context: context,
                      child: Text(
                        localizations.arabic,
                        style: context.labelMedium?.copyWith(
                          color: !provider.isEnglish
                              ? Colors.white
                              : provider.isDark
                              ? context.colors.primary
                              : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(localizations.theme, style: context.labelMedium),
                    const Spacer(),
                    _selectionChip(
                      isSelected: !provider.isDark,
                      onTap: () {
                        provider.changeTheme(ThemeMode.light);
                      },
                      context: context,
                      child: Icon(
                        Icons.light_mode,
                        color: !provider.isDark
                            ? Colors.white
                            : context.colors.primary,
                      ),
                    ),
                    8.horizontalSpacing,
                    _selectionChip(
                      isSelected: provider.isDark,
                      onTap: () {
                        provider.changeTheme(ThemeMode.dark);
                      },
                      context: context,
                      child: Icon(
                        Icons.dark_mode,
                        color: provider.isDark
                            ? Colors.white
                            : context.colors.primary,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      final bool isOnboardingSeen =
                          prefs.getBool("isOnboardingSeen") ?? false;

                      if (!context.mounted) return;

                      if (!isOnboardingSeen) {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.onBoarding,
                        );
                      } else if (!AuthService.isUserLoggedIn()) {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      } else {
                        Navigator.pushReplacementNamed(context, AppRoutes.home);
                      }
                    },
                    child: Text(localizations.letsStart),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _selectionChip({
    required Widget child,
    required bool isSelected,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    final borderRadius = BorderRadius.circular(8);

    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.primary : Colors.transparent,
          border: Border.all(width: 1, color: context.colors.primary),
          borderRadius: borderRadius,
        ),
        child: child,
      ),
    );
  }
}
