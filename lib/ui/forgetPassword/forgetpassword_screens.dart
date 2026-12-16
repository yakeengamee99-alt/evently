import 'package:evently/core/extension/context_extension.dart';
import 'package:evently/core/extension/widget_extension.dart';
import 'package:flutter/material.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.Localizations.forgetPasswordTitle,
          style: context.titleMedium!.copyWith(color: context.colors.onSurface),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(
                    "assets/images/forgetpassword.png",
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              24.verticalSpacing,
              FilledButton(
                onPressed: () {},
                child: Text(context.Localizations.resetPassword),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
