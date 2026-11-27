import 'package:evently/core/config/app_config.dart';
import 'package:evently/core/l10n/app_localizations.dart';
import 'package:evently/core/utils/validators.dart';
import 'package:evently/firebase/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScrren extends StatefulWidget {
  static const String routeName = "/signup";
  SignupScrren({super.key});

  @override
  State<SignupScrren> createState() => _SignupScrrenState();
}

class _SignupScrrenState extends State<SignupScrren> {
  TextEditingController nameController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  TextEditingController passwordConfirmationController =
      TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AuthService authService = AuthService();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfig>(context);
    var locale = AppLocalizations.of(context)!;
    var validator = Validator();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: formKey,
              child: Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/app_logo_${provider.themeMode == ThemeMode.light ? "light" : "dark"}.png",
                      width: MediaQuery.sizeOf(context).width * 0.4,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    locale.createAccountTitle,
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(fontWeight: FontWeight.bold),
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: nameController,
                    validator: (input) =>
                        validator.nameValidation(input, locale),
                    decoration: InputDecoration(
                      hintText: locale.enterName,
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: emailController,
                    validator: (input) =>
                        validator.emailValidation(input, locale),
                    decoration: InputDecoration(
                      hintText: locale.enterEmail,
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: passwordController,
                    validator: (input) =>
                        validator.passwordValidation(input, locale),
                    decoration: InputDecoration(
                      hintText: locale.enterPassword,
                      prefixIcon: Icon(Icons.lock_outlined),
                      suffixIcon: Icon(Icons.visibility_off),
                    ),
                  ),
                  TextFormField(
                    autovalidateMode: .onUserInteraction,
                    controller: passwordConfirmationController,
                    validator: (input) =>
                        validator.passwordConfirmationValidation(
                          input,
                          passwordController.text,
                          locale,
                        ),
                    decoration: InputDecoration(
                      hintText: locale.confirmPassword,
                      prefixIcon: Icon(Icons.lock_outlined),
                      suffixIcon: Icon(Icons.visibility_off),
                    ),
                  ),

                  FilledButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        try {
                          setState(() {
                            isLoading = true;
                          });
                          var user = await authService
                              .createAccountWithEmailAndPassword(
                                emailController.text,
                                passwordController.text,
                                nameController.text,
                              );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Account created successfully ${user?.displayName}",
                              ),
                            ),
                          );
                          Navigator.pop(context);
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "The password provided is too weak.",
                                ),
                              ),
                            );
                          } else if (e.code == 'email-already-in-use') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "The account already exists for that email.",
                                ),
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(SnackBar(content: Text("e")));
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
                        : Text(locale.signUp),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(locale.dontHaveAccount),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(locale.login),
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
                      // todo login with google
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/googel_login.png",
                          scale: 1.4,
                        ),
                        SizedBox(width: 16),
                        Text(locale.signUpWithGoogle),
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
