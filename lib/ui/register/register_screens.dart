import 'package:evently/core/data/firebase/auth_service.dart';
import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:evently/core/provider/app_config_provider.dart';
import 'package:evently/core/routes/app_routes.dart';
import 'package:evently/core/utils/validators.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isPasswordObscured = true;
  bool isConfirmPasswordObscured = true;
  bool _isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> onSignUpPressed() async {
    if (_isLoading) return;
    if (formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        await AuthService.registerUserWithEmailAndPassword(
          emailController.text.trim(),
          passwordController.text,
          nameController.text.trim(),
        );
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("User created successfully"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      } on FirebaseAuthException catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.message ?? "Registration failed"),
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
                32.verticalSpacing,
                Text(
                  context.Localizations.createYourAccount,
                  style: context.titleLarge!.copyWith(
                    color: context.colors.primary,
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) => Validators.validateName(input, context),
                  decoration: InputDecoration(
                    hintText: context.Localizations.enterYourName,
                    prefixIcon: const Icon(Icons.person),
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) =>
                      Validators.validateEmail(input, context),
                  decoration: InputDecoration(
                    hintText: context.Localizations.enterYourEmail,
                    prefixIcon: const Icon(Icons.email),
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: passwordController,
                  keyboardType: TextInputType.visiblePassword,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) =>
                      Validators.validatePassword(input, context),
                  obscureText: isPasswordObscured,
                  decoration: InputDecoration(
                    hintText: context.Localizations.enterYourPassword,
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordObscured = !isPasswordObscured;
                        });
                      },
                      icon: Icon(
                        isPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                16.verticalSpacing,
                TextFormField(
                  controller: confirmPasswordController,
                  keyboardType: TextInputType.visiblePassword,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  validator: (input) => Validators.validateConfirmPassword(
                    input,
                    passwordController.text,
                    context,
                  ),
                  obscureText: isConfirmPasswordObscured,
                  decoration: InputDecoration(
                    hintText: context.Localizations.confirmYourPassword,
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordObscured =
                              !isConfirmPasswordObscured;
                        });
                      },
                      icon: Icon(
                        isConfirmPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                ),
                24.verticalSpacing,
                FilledButton(
                  onPressed: onSignUpPressed,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(context.Localizations.signUp),
                ),
                16.verticalSpacing,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.Localizations.alreadyHaveAnAccount,
                      style: context.labelMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.login,
                        );
                      },
                      child: Text(context.Localizations.login),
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
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/images/google.png"),
                      8.horizontalSpacing,
                      Text(context.Localizations.signUpWithGoogle),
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
