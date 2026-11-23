import 'package:fa5_creativity_app/model/app_user.dart';
import 'package:flutter/material.dart';

class LoginService {
  static final List<AppUser> _registeredUsers = [];

  void _showErrorDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium!
              .copyWith(fontWeight: FontWeight.bold),
        ),
        content: Text(message, style: Theme.of(context).textTheme.titleMedium),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<AppUser?> loginRequest({
    required BuildContext context,
    required String username,
    required String password,
  }) async {
    await Future.delayed(Durations.medium2);

    if (!context.mounted) {
      return null;
    }

    final trimmedUser = username.trim().toLowerCase();
    final trimmedPass = password.trim();

    for (final user in _registeredUsers) {
      if (user.username.toLowerCase() == trimmedUser &&
          user.password == trimmedPass) {
        return user;
      }
    }

    _showErrorDialog(
      context,
      'Login failed.',
      'Invalid username or password. Please check your credentials or sign up for an account.',
    );
    return null;
  }

  Future<String?> register({
    required BuildContext context,
    required String username,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    await Future.delayed(Durations.medium2);

    if (!context.mounted) {
      return null;
    }

    final trimmedUser = username.trim();
    final exists = _registeredUsers.any(
      (u) => u.username.toLowerCase() == trimmedUser.toLowerCase(),
    );

    if (exists) {
      _showErrorDialog(
        context,
        'Registration failed.',
        'That username is already taken. Please choose another one.',
      );
      return null;
    }

    final newUser = AppUser(
      username: trimmedUser,
      password: password.trim(),
      firstName: firstName.trim(),
      lastName: lastName.trim(),
    );

    _registeredUsers.add(newUser);
    return 'Account created for ${newUser.firstName}! You can now log in!';
  }
}
