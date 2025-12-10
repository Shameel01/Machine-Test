import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget{
  final bool loading;
  final String text;
  final VoidCallback onPressed;

  LoadingButton({super.key, required this.loading,required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
   
    return ElevatedButton(onPressed: loading ?null:onPressed,
     child: SizedBox(
      height: 48,
      child: Center(
        child: loading?CircularProgressIndicator.adaptive():Text(text),
      ),
     ),);
  }
}