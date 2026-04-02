import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
        ),
        onPressed: () {
          // Navigator.pushAndRemoveUntil
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.getStarted,
            (route) => false,
          );
        },
        child: const Text(
          'Logout',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}