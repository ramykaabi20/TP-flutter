import 'package:flutter/material.dart';
import '../../widgets/custom_input_decoration.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  String? username;
  String? email;
  String? birthdate;
  String? adresse;
  String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF216BEB),
        title: const Text(
          "Sign Up",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            //1: Image
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Image.asset(
                "assets/images.jpeg",
                width: 250,
              ),
            ),

            //2: Username
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              child: TextFormField(
                //Decoration
                decoration: CustomInputDecoration.decoration(
                  "UserName",
                  "Enter Your UserName",
                  const Icon(Icons.person_3_outlined),
                ),
                onSaved: (newValue) => username = newValue!,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "UserName should not be empty";
                  }
                  return null;
                },
              ),
            ),

            //3: Email
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              child: TextFormField(
                //Decoration
                decoration: CustomInputDecoration.decoration(
                  "Email",
                  "Enter Your Email",
                  const Icon(Icons.email_outlined),
                ),
                keyboardType: TextInputType.emailAddress,
                onSaved: (newValue) => email = newValue!,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Email should not be empty";
                  }
                  return null;
                },
              ),
            ),

            //4: Birthdate
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              child: TextFormField(
                //Decoration
                decoration: CustomInputDecoration.decoration(
                  "Birthdate",
                  "Enter Your Birthdate",
                  const Icon(Icons.calendar_today_outlined),
                ),
                onSaved: (newValue) => birthdate = newValue!,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Birthdate should not be empty";
                  }
                  return null;
                },
              ),
            ),

            //5: Adresse
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              child: TextFormField(
                //Decoration
                decoration: CustomInputDecoration.decoration(
                  "Adresse",
                  "Enter Your Adresse",
                  const Icon(Icons.location_on_outlined),
                ),
                onSaved: (newValue) => adresse = newValue!,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Adresse should not be empty";
                  }
                  return null;
                },
              ),
            ),

            //6: Password
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
              child: TextFormField(
                //Decoration
                decoration: CustomInputDecoration.decoration(
                  "Password",
                  "Enter Your Password",
                  const Icon(Icons.lock_outlined),
                ),
                obscureText: true,
                onSaved: (newValue) => password = newValue!,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Password should not be empty";
                  }
                  if (value.length < 8) {
                    return "Password must have at least 8 characters";
                  }
                  return null;
                },
              ),
            ),

            //7: Submit Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
              child: ElevatedButton(
                onPressed: () {
                  //validate
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("SignUp"),
                          content: const Text("User added successfully! check your inbox"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF216BEB),
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

