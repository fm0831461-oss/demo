import 'package:demo/Provider/auth_provider.dart';
import 'package:demo/Screens/home_screen.dart';

import 'package:demo/Widgets/custom_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> ckey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final logPro = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey, title: Text("Login")),
      body: Form(
        key: ckey,
        child: Column(
          children: [
            CustomAuth(
              label: "Email",
              prefixIcon: Icons.email,
              controll: email,
            ),
            CustomAuth(
              label: "Password",
              prefixIcon: Icons.lock,
              controll: password,
            ),
            ElevatedButton(
              onPressed: () async {
                if (ckey.currentState!.validate()) {
                  final succes = await logPro.login(
                    email: email.text,
                    password: password.text,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(logPro.model?.message ?? "")),
                  );
                  if (!context.mounted) return;
                  if (succes) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  }
                }
              },
              child: Text("LOGIN"),
            ),
          ],
        ),
      ),
    );
  }
}
