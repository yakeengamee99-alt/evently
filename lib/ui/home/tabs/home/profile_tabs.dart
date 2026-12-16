import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class ProfileTabs extends StatelessWidget {
  const ProfileTabs({super.key});
  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return SafeArea(
      child: ListView(
        children: [
          Row(
            mainAxisAlignment: .center,
            children: [
              Image.asset(
                "assets/images/Profile pic.png",
                width: MediaQuery.of(context).size.width * 0.4,
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            AuthService.userName,
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: .center,
          ),
          SizedBox(height: 8),
          Text(
            AuthService.email,
            style: Theme.of(context).textTheme.labelLarge,
            textAlign: .center,
          ),
          SizedBox(height: 8),
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: provider.appColors.inputs,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(width: 1, color: provider.appColors.stroke),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Dark Mode",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Switch(
                  value: provider.isDark,
                  onChanged: (isDark) {
                    if (isDark) {
                      provider.changeTheme(ThemeMode.dark);
                    } else {
                      provider.changeTheme(ThemeMode.light);
                    }
                  },
                ),
              ],
            ),
          ),

          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: provider.appColors.inputs,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(width: 1, color: provider.appColors.stroke),
            ),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  "Change Language",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Switch(
                  value: provider.isEnglish,
                  onChanged: (isEnglish) {
                    if (isEnglish) {
                      provider.changeLanguage("en");
                    } else {
                      provider.changeLanguage("ar");
                    }
                  },
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              DialogUtils.showAlertDialog(
                context,
                title: "LogOut",
                content: "Are you sure you want logout?",
                positiveActionTitle: "LogOut",
                nagativeActionTitle: "Cancel",
                posAction: () async {
                  await AuthService.logOut();
                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                },
              );
            },
            child: Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: provider.appColors.inputs,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1, color: provider.appColors.stroke),
              ),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("LogOut", style: Theme.of(context).textTheme.labelLarge),
                  Icon(Icons.logout, color: provider.appColors.error),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
