import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/utils/validators.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreens extends StatefulWidget {
  const LoginScreens({super.key});

  @override
  State<LoginScreens> createState() => _LoginScreensState();
}

class _LoginScreensState extends State<LoginScreens> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isObscured = true;
  bool _isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> onLoginPressed() async {
    if (_isLoading) return;
    if (formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        await AuthService.loginWithEmailAndPassword(
          emailController.text.trim(),
          passwordController.text,
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Logged in successfully"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } on FirebaseAuthException catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message ?? "Authentication failed"),
            backgroundColor: Colors.red,
          ),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
        );
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  Future<void> onGoogleLoginPressed() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    try {
      final user = await AuthService.signInWithGoogle();
      if (!mounted) return;
      if (user != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Logged in with Google successfully"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      }
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message ?? "Google sign-in failed"),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppConfigProvider provider = Provider.of<AppConfigProvider>(context);
    return Scaffold(
      body: Form(
        key: formKey,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/Evently_${provider.isDark ? "dark" : "light"}.png",
                    width: context.width * 0.4,
                  ),
                ),
                64.verticalSpacing,
                Text(
                  context.Localizations.loginToYourAccount,
                  style: context.titleLarge!.copyWith(
                    color: context.colors.primary,
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: context.Localizations.enterYourEmail,
                    prefixIcon: const Icon(Icons.email),
                  ),
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) =>
                      Validators.validateEmail(input, context),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  obscureText: isObscured,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) =>
                      Validators.validatePassword(input, context),
                  decoration: InputDecoration(
                    hintText: context.Localizations.enterYourPassword,
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isObscured = !isObscured;
                        });
                      },
                      icon: Icon(
                        isObscured ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                8.verticalSpacing,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.forget_password,
                        );
                      },
                      child: Text(context.Localizations.forgetPassword),
                    ),
                  ],
                ),
                48.verticalSpacing,
                FilledButton(
                  onPressed: onLoginPressed,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(context.Localizations.login),
                ),
                16.verticalSpacing,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.Localizations.dontHaveAnAccount,
                      style: context.labelMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.register,
                        );
                      },
                      child: Text(context.Localizations.signUp),
                    ),
                  ],
                ),
                16.verticalSpacing,
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: context.colors.secondary,
                        thickness: 1,
                      ),
                    ),
                    8.horizontalSpacing,
                    Text(context.Localizations.or),
                    8.horizontalSpacing,
                    Expanded(
                      child: Divider(
                        color: context.colors.secondary,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
                16.verticalSpacing,
                OutlinedButton(
                  onPressed: onGoogleLoginPressed,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/images/google.png"),
                      8.horizontalSpacing,
                      Text(context.Localizations.loginWithGoogle),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
