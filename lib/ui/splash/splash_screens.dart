import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreens extends StatefulWidget {
  const SplashScreens({super.key});

  @override
  State<SplashScreens> createState() => _SplashScreensState();
}

class _SplashScreensState extends State<SplashScreens> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.setup);
    });
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider appConfigProvider = Provider.of<AppConfigProvider>(
      context,
    );
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: SafeArea(
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(
                    "assets/images/Evently_${appConfigProvider.isDark ? "dark" : "light"}.png",
                    width: size.width * 0.6,
                  ),
                ),
              ),
              Image.asset(
                "assets/images/Logo_${appConfigProvider.isDark ? "dark" : "light"}.png",
                width: size.width * 0.6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
