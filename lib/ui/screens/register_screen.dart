import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var locale = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(locale.register, style: const TextStyle(color: Color(0xFF14110F))),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF5669FF)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Image.asset("assets/images/evently_logo.png", height: 120),
            const SizedBox(height: 30),


            TextField(
              decoration: InputDecoration(
                hintText: locale.first_name,
                prefixIcon: const Icon(Icons.person, color: Color(0xFF7B7B7B)),
                border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              decoration: InputDecoration(
                hintText: locale.last_name,
                prefixIcon: const Icon(Icons.person_outline, color: Color(0xFF7B7B7B)),
                border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
              ),
            ),
            const SizedBox(height: 15),


            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: locale.password,
                prefixIcon: const Icon(Icons.lock, color: Color(0xFF7B7B7B)),
                border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
              ),
            ),
            const SizedBox(height: 15),


            TextField(
              obscureText: true,
              decoration: InputDecoration(
                hintText: locale.confirm_password,
                prefixIcon: const Icon(Icons.lock_reset, color: Color(0xFF7B7B7B)),
                border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
              ),
            ),
            const SizedBox(height: 30),


            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5669FF),
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Text(
                locale.create_account,
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}