import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/models/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isOnboardingSeen", true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppConfigProvider>(context);
    final pages = OnboardingModel.pages;
    final isLastPage = currentIndex == pages.length - 1;

    return Scaffold(
      backgroundColor: provider.appColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            children: [
              // Top Bar: Back Button + Evently Logo + Skip Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 60,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: currentIndex > 0
                          ? InkWell(
                              onTap: () {
                                _pageController.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                );
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: provider.appColors.inputs,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: provider.appColors.stroke,
                                  ),
                                ),
                                child: Icon(
                                  Icons.arrow_back_ios_new,
                                  size: 16,
                                  color: provider.appColors.primary,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                  Image.asset(
                    provider.isDark
                        ? "assets/images/Evently_dark.png"
                        : "assets/images/Evently_light.png",
                    height: 28,
                  ),
                  SizedBox(
                    width: 60,
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: !isLastPage
                          ? InkWell(
                              onTap: _finishOnboarding,
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: provider.appColors.inputs,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: provider.appColors.stroke,
                                  ),
                                ),
                                child: Text(
                                  "Skip",
                                  style: TextStyle(
                                    color: provider.appColors.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),

              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final item = pages[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.asset(
                              provider.isDark
                                  ? item.imageDark
                                  : item.imageLight,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.length,
                            (dotIndex) => AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              height: 6,
                              width: currentIndex == dotIndex ? 20 : 6,
                              decoration: BoxDecoration(
                                color: currentIndex == dotIndex
                                    ? provider.appColors.primary
                                    : provider.appColors.stroke,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          item.title,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: provider.appColors.onSurface,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.description,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                height: 1.5,
                                color: provider.appColors.secondary,
                              ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    );
                  },
                ),
              ),

              // Next / Get started Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (isLastPage) {
                      _finishOnboarding();
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: provider.appColors.primary,
                    foregroundColor: provider.appColors.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    isLastPage ? "Get started" : "Next",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
