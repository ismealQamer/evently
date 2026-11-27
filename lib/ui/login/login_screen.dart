import 'package:evently/core/config/app_config.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/utils/validators.dart';
import 'package:evently/firebase/auth_service.dart';
import 'package:evently/ui/foreget_password/foreget_password_screen.dart';
import 'package:evently/ui/home/home_screen.dart';
import 'package:evently/ui/signup/signup_scrren.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  static const String routeName = "/login";
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;
  AuthService authService = AuthService();
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    var validator = Validator();
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 24,
                crossAxisAlignment: .start,
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/app_logo_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                      width: MediaQuery.sizeOf(context).width * 0.4,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    locale.loginTitle,
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextFormField(
                    controller: emailController,
                    autovalidateMode: .onUserInteraction,
                    validator: (input) =>
                        validator.emailValidation(input, locale),
                    decoration: InputDecoration(
                      hint: Text(locale.enterEmail),
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  Column(
                    children: [
                      TextFormField(
                        controller: passwordController,
                        autovalidateMode: .onUserInteraction,
                        validator: (input) =>
                            validator.passwordValidation(input, locale),
                        decoration: InputDecoration(
                          hint: Text(locale.enterPassword),
                          prefixIcon: Icon(Icons.lock_outlined),
                          suffixIcon: Icon(Icons.visibility_off),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                ForegetPasswordScreen.routeName,
                              );
                            },
                            child: Text(locale.forgetPasswordQuestion),
                          ),
                        ],
                      ),
                      FilledButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            try {
                              setState(() {
                                isLoading = true;
                              });
                              await authService
                                  .loginAccountWithEmailAndPassword(
                                    emailController.text,
                                    passwordController.text,
                                  );

                              Navigator.pushReplacementNamed(
                                // ignore: use_build_context_synchronously
                                context,
                                HomeScreen.routeName,
                              );
                            } on FirebaseAuthException catch (e) {
                              if (e.code == 'user-not-found') {
                                ScaffoldMessenger.of(
                                  // ignore: use_build_context_synchronously
                                  context,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "No user found for that email.",
                                    ),
                                  ),
                                );
                              } else if (e.code == 'wrong-password') {
                                ScaffoldMessenger.of(
                                  // ignore: use_build_context_synchronously
                                  context,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Wrong password provided for that user.",
                                    ),
                                  ),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(
                                // ignore: use_build_context_synchronously
                                context,
                              ).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            } finally {
                              setState(() {
                                isLoading = false;
                              });
                            }
                          }
                        },
                        child: isLoading
                            ? CircularProgressIndicator(
                                color: Theme.of(context).colorScheme.surface,
                              )
                            : Text(locale.login),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(locale.dontHaveAccount),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, SignupScrren.routeName);
                        },
                        child: Text(locale.signUp),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.8),
                        child: Text(locale.orDivider),
                      ),
                      Expanded(child: Divider()),
                    ],
                  ),
                  OutlinedButton(
                    onPressed: () {
                      // todo login with googel
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/googel_login.png",
                          scale: 1.4,
                        ),
                        SizedBox(width: 16),
                        Text(locale.loginWithGoogle),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
