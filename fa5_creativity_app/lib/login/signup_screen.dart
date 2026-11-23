import 'package:fa5_creativity_app/service/login_service.dart';
import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen(
    this.switchTheme, {
    super.key,
    required this.successRegister,
    required this.cancelRegister,
  });

  final void Function() switchTheme;
  final void Function(String) successRegister;
  final void Function() cancelRegister;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final loginService = LoginService();
  final formKey = GlobalKey<FormState>();

  bool showPassword = false;
  var enteredUsername = '';
  var enteredPassword = '';
  var enteredFirstname = '';
  var enteredLastName = '';
  var isSending = false;

  void register() async {
    if (formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() {
        isSending = true;
      });

      formKey.currentState!.save();

      final newUser = await loginService.register(
        context: context,
        username: enteredUsername,
        password: enteredPassword,
        firstName: enteredFirstname,
        lastName: enteredLastName,
      );
      if (!mounted) return;

      if (newUser != null) {
        widget.successRegister(newUser);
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
          icon: Icon(Icons.brightness_6),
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
                    width: 200,
                    height: 200,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),

                  Text(
                    'Monitor the Weather!',
                    style: Theme.of(context).textTheme.titleLarge!
                        .copyWith(fontSize: 30),
                    textAlign: TextAlign.center,
                  ),
                  TextFormField(
                    maxLength: 50,
                    style: Theme.of(context).textTheme.titleMedium,
                    decoration: InputDecoration(
                      labelText: 'First Name',
                      prefixIcon: Icon(Icons.badge_outlined),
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
                      if (value == null || value.isEmpty) {
                        return 'Kindly enter your first name';
                      }

                      return null;
                    },
                    onSaved: (value) {
                      enteredFirstname = value!;
                    },
                  ),
                  TextFormField(
                    maxLength: 50,
                    style: Theme.of(context).textTheme.titleMedium,
                    decoration: InputDecoration(
                      label: Text('Last Name'),
                      prefixIcon: Icon(Icons.badge_outlined),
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
                      if (value == null || value.isEmpty) {
                        return 'Kindly enter your last name';
                      }

                      return null;
                    },
                    onSaved: (value) {
                      enteredLastName = value!;
                    },
                  ),
                  TextFormField(
                    maxLength: 50,
                    style: Theme.of(context).textTheme.titleMedium,
                    decoration: InputDecoration(
                      label: Text('Username'),
                      prefixIcon: Icon(Icons.person_outline),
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
                      if (value == null || value.trim().length < 3) {
                        return 'Username must be at least 3 characters';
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
                      prefixIcon: Icon(Icons.lock),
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
                      if (value == null || value.trim().length < 4) {
                        return 'Password must be at least 4 characters';
                      }

                      return null;
                    },
                    onSaved: (value) {
                      enteredPassword = value!;
                    },
                  ),
                  ElevatedButton(
                    onPressed: isSending ? null : register,
                    child: isSending
                        ? SizedBox(
                            height: 16,
                            width: 16,
                            child: CircularProgressIndicator(),
                          )
                        : Text('Signup'),
                  ),

                  TextButton(
                    onPressed: isSending ? null : widget.cancelRegister,
                    child: Text('Cancel'),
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
