import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    AppConfigProvider appConfigProvider = Provider.of<AppConfigProvider>(
      context,
    );
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text("Welcome Back", style: context.labelSmall),
              8.verticalSpacing,
              Text(AuthService.userName, style: context.labelLarge),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            appConfigProvider.changeTheme(
              appConfigProvider.isDark ? ThemeMode.light : ThemeMode.dark,
            );
          },
          icon: Icon(
            appConfigProvider.isDark ? Icons.light_mode : Icons.dark_mode,
          ),
        ),
        InkWell(
          onTap: () {
            appConfigProvider.changeLanguage(
              appConfigProvider.isEnglish ? 'ar' : 'en',
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: context.colors.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: Text(
              appConfigProvider.isEnglish ? "AR" : "EN",
              style: context.labelSmall?.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    ).paddingAll(16);
  }
}
