import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/model/app_user.dart';
import 'package:fa5_creativity_app/service/login_service.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen(
    this.switchTheme,
    this.successfulRegistration,
    this.successMessage, {
    super.key,
    required this.goToHome,
    required this.goToRegister,
  });

  final void Function() switchTheme;
  final bool successfulRegistration;
  final String successMessage;
  final void Function(AppUser) goToHome;
  final void Function() goToRegister;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginService = LoginService();
  final formKey = GlobalKey<FormState>();
  bool showPassword = false;
  var enteredUsername = '';
  var enteredPassword = '';
  var isSending = false;

  void login() async {
    if (formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() {
        isSending = true;
      });

      formKey.currentState!.save();

      final user = await loginService.loginRequest(
        context: context,
        username: enteredUsername,
        password: enteredPassword,
      );

      if (!mounted) return;

      if (user != null) {
        widget.goToHome(user);
      } else {
        setState(() {
          isSending = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.switchTheme,
          icon: const Icon(Icons.brightness_6),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppConfig.padLarge),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  Image.asset(
                    'assets/img/walklogo.png',
                    width: 300,
                    height: 300,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                  if (widget.successfulRegistration &&
                      widget.successMessage.isNotEmpty)
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: EdgeInsets.all(AppConfig.padMedium),
                        child: Row(
                          spacing: 10,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: AppConfig.scoreGreat,
                            ),
                            Expanded(
                              child: Text(
                                widget.successMessage,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  SizedBox(height: 4),
                  TextFormField(
                    style: Theme.of(context).textTheme.titleMedium,
                    decoration: InputDecoration(
                      label: Text('Username'),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimaryContainer,
                          width: 5,
                        ),
                      ),
                    ),
                    enabled: !isSending,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kindly enter your username';
                      }

                      return null;
                    },
                    onSaved: (value) {
                      enteredUsername = value!;
                    },
                  ),
                  TextFormField(
                    style: Theme.of(context).textTheme.titleMedium,
                    decoration: InputDecoration(
                      label: Text('Password'),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            showPassword = !showPassword;
                          });
                        },
                        icon: showPassword
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimaryContainer,
                          width: 5,
                        ),
                      ),
                    ),
                    enabled: !isSending,
                    obscureText: !showPassword,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Kindly enter your password';
                      }

                      return null;
                    },
                    onSaved: (value) {
                      enteredPassword = value!;
                    },
                  ),
                  ElevatedButton(
                    onPressed: isSending ? null : login,
                    child: isSending
                        ? SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(),
                          )
                        : Text('Login'),
                  ),
                  TextButton(
                    onPressed: isSending ? null : widget.goToRegister,
                    child: Text('Does not have an account yet? Sign Up now!'),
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
