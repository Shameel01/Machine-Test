import 'package:flutter/material.dart';
import 'package:machine_test/providers/auth_provider.dart';
import 'package:machine_test/ui/screens/dashboard_screen.dart';
import 'package:machine_test/ui/screens/signup_screens.dart';
import 'package:machine_test/ui/widgets/custom_text_field.dart';
import 'package:machine_test/ui/widgets/loading_button.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _form = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            child: Padding(padding:   const EdgeInsets.all(16.0),
            child: Form(
              key: _form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomTextField(
                      controller: emailC, 
                      label: 'Email',
                      keyboardType: TextInputType.emailAddress,
                       validator: (v) {

                        if (v == null || v.trim().isEmpty) return 'Enter email';
                        if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                        .hasMatch(v.trim())) return 'Enter a valid email';
                         return null;
                     },
                    ),
                    const SizedBox(height: 12),
                    CustomTextField(
                      controller: passC,
                       label: 'Password',
                        obscureText: true,
                         validator: (v) => (v==null || v.length<6) ? 'Password min 6 chars' : null,
                    ),
                    const SizedBox(height: 20),
                    LoadingButton(loading: context.watch<AuthProvider>().loading,
                    text: 'Login', 
                    onPressed: () async {
                      final ok = await context.read<AuthProvider>().login(emailC.text.trim(), passC.text);
                      if (!mounted) return;
                      if(ok){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> const DashboardScreen()));}
                    }),
                     const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const SignUpScreen()),
                      ),
                      child: const Text('Create account'),
                    ),
                ],
              )),
            ),
          ),
        ),
      ),
    );
  }
}