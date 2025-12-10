import 'package:flutter/material.dart';
import 'package:machine_test/providers/auth_provider.dart';
import 'package:machine_test/ui/widgets/custom_text_field.dart';
import 'package:machine_test/ui/widgets/loading_button.dart';
import 'package:provider/provider.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  final _form = GlobalKey<FormState>();
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final confirmC = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _form,
          child: Column(
            children: [
              CustomTextField(
                controller: nameC,
                label: "Full Name",
                validator: (value)=>(value==null || value.isEmpty)?"Please enter your name":null,   
              ),
              const SizedBox(height: 12),
              CustomTextField(controller: emailC,
               label: "Email",
               keyboardType: TextInputType.emailAddress,
                validator: (value) {
                      if (value==null||value.isEmpty) return 'Enter email';
                      if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
    .hasMatch(value.trim())) {
  return 'Enter a valuealid email';
}
                      return null;
                    },),
                     const SizedBox(height: 12),
                  CustomTextField(
                    controller: passC,
                    label: 'Password',
                    obscureText: true,
                    validator: (value) {
                      if (value==null || value.length < 6) return 'Password min 6 chars';
                      return null;
                    },
                  ),
              const SizedBox(height: 12),
               CustomTextField(
                    controller: confirmC,
                    label: 'Confirm Password',
                    obscureText: true,
                    validator: (value) {
                      if (value!=passC.text) return 'Passwords do not match';
                      return null;
                    },),
                    LoadingButton(loading: false, text: 'Sign Up', onPressed: ()async{
                       if (_form.currentState?.validate() ?? false) {
                       try{
                        final auth = context.read<AuthProvider>();
                     await auth.register(nameC.text.trim(), emailC.text.trim(), passC.text);
                     if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Registered. Please login.')),
                   );
                   Navigator.pop(context);
                    }
                  } catch (e) {
                  if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed: $e')),
                       );
                        }
    
                       }
                     }
                    })
            ],
          )
        ),
      ),  
    );
  }
}