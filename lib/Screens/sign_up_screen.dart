import 'package:demo/Provider/auth_provider.dart';
import 'package:demo/Screens/login_screen.dart';
import 'package:demo/Widgets/custom_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  GlobalKey<FormState> ckey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final logPro = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey, title: Text("SignUp")),
      body: Form(
        key: ckey,
        child: Column(
          children: [
            CustomAuth(label: "Name", prefixIcon: Icons.person, controll: name),
            CustomAuth(
              label: "Email",
              prefixIcon: Icons.email,
              controll: email,
            ),
            CustomAuth(
              label: "Password",
              prefixIcon: Icons.lock,
              controll: password,
              obscure: false,
            ),
            CustomAuth(
              label: "Phone",
              prefixIcon: Icons.phone,
              controll: phone,
            ),
            ElevatedButton(
              onPressed: () async {
                if (ckey.currentState!.validate()) {
                  final succes = await logPro.signUp(
                    email: email.text,
                    password: password.text,
                    name: name.text,
                    phone: phone.text,
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(logPro.model?.message ?? "")),
                  );
                  if (!context.mounted) return;
                  if (succes) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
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
