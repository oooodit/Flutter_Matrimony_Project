
import 'package:flutter/material.dart';

class Customtextform extends StatelessWidget {

  String labeltext;

  Customtextform({super.key, required this.labeltext});

  @override
  Widget build(BuildContext context) {

    //var formkey = GlobalKey().currentState;
    var usernameController = TextEditingController();
    return TextFormField(
      controller: usernameController,
      validator: (value) {
        if(usernameController.value == null || usernameController.value == "")
        {
          return "Enter valid username";
        }
      },

      decoration: InputDecoration(
        labelText:labeltext,
        border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
      ),
    );
  }
}
