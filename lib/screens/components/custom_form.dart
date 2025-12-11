import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyCustomForm extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return MyCustomFormState();
  }
}

class MyCustomFormState extends State<MyCustomForm> {
  final _formKey = GlobalKey<FormState>();
  var _debounce;

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
              child: Column(
                  children: [
                    TextFormField(
                      onChanged: (value) {

                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter some text!";
                        }
                        return null;
                      },
                    ),
                    ElevatedButton(
                        onPressed: () {
                          if(_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    backgroundColor: Colors.green,
                                    content: Text("Submitted form.")
                                )
                            );
                          }
                        },
                        child: Icon(Icons.add_circle_outline))
                  ]),
            )));
  }
}
