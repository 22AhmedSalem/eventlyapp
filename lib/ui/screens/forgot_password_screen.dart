import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Change Setting", style: TextStyle(color: Color(0xFF5669FF))),
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF5669FF)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Image.asset("assets/images/change_setting.png", height: 300),
      ),
    );
  }
}