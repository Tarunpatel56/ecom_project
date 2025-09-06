import 'package:ecom/login/login_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'forget_password.dart';

class CreateScreen extends StatefulWidget {
  CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  bool hidePassword = true;
  bool chidePassword = true;
  bool acceptTC = false;
  final TextEditingController emailcontroller = TextEditingController();

  final TextEditingController passwordcontroller = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  final formKey = GlobalKey<FormState>();
  String gender = 'male';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [SizedBox(height: 30,),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Create an \naccount ',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: emailcontroller,
                validator: (value) {
                  if (value!.contains("@") == false) {
                    return "please enter valid email";
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fillColor: const Color.fromARGB(255, 235, 234, 234),

                  filled: true,
                  // label: Text('Email'),
                  hint: Text("Username and Email "),
                  prefixIcon: Icon(Icons.person),
                ),
                cursorColor: Colors.black,
              ),

              SizedBox(height: 30),
              TextFormField(
                controller: passwordcontroller,
                obscureText: hidePassword,
                keyboardType: TextInputType.visiblePassword,
                validator: (value) {
                  if (value!.length < 8) {
                    return "please enter 8 digit pass";
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fillColor: const Color.fromARGB(255, 235, 234, 234),
                  filled: true,
                  // label: Text('password'),
                  hint: Text(' Password'),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: InkWell(
                    onTap: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    child: Icon(
                      hidePassword
                          ? Icons.remove_red_eye_sharp
                          : Icons.panorama_fish_eye,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 30),
              TextFormField(
                controller: confirmPasswordController,
                obscureText: chidePassword,
                keyboardType: TextInputType.visiblePassword,
                validator: (value) {
                  if (value!.length < 8) {
                    return "please enter 8 digit pass";
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fillColor: const Color.fromARGB(255, 235, 234, 234),
                  filled: true,
                  // label: Text('password'),
                  hint: Text('Confirm Password'),
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: InkWell(
                    onTap: () {
                      setState(() {
                        chidePassword = !chidePassword;
                      });
                    },
                    child: Icon(
                      chidePassword
                          ? Icons.remove_red_eye_sharp
                          : Icons.panorama_fish_eye,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 17),

              Row(
                children: [
                  Checkbox(
                    value: acceptTC,
                    onChanged: (v) {
                      setState(() {
                        acceptTC = v ?? false;
                      });
                    },
                  ),

                  Align(
                    alignment: Alignment.topLeft,
                    child: RichText(
                      text: TextSpan(
                        text: "By clicking the",
                        style: TextStyle(color: Colors.black),
                        children: [
                          TextSpan(
                            text: " Register ",
                            style: TextStyle(
                              color: Colors.redAccent,
                              textBaseline: TextBaseline.alphabetic,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              },
                          ),
                          TextSpan(
                            text: "button, you agree \nto the public offer",
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Text("Select Gender"),
              // Row(
              //   children: [
              //     Radio(
              //       value: 'male',
              //       groupValue: gender,
              //       onChanged: (v) {
              //         setState(() {
              //           gender = 'male';
              //         });
              //       },
              //     ),
              //     Text("Male"),
              //   ],
              // ),
              // Row(
              //   children: [
              //     Radio(
              //       value: 'female',
              //       groupValue: gender,
              //       onChanged: (v) {
              //         setState(() {
              //           gender = 'female';
              //         });
              //       },
              //     ),
              //     Text("Female"),
              //   ],
              // ),

              // Chip(label: Text("male")),
              // Chip(label: Text("Female")),

              SizedBox(height: 80),
              SizedBox(
                width: 450,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      signUpUser(context);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("please fill this form")),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: Text(
                    'Create Account',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 5),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "You have already Account",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextSpan(
                      text: " Click Here",
                      style: TextStyle(color: Colors.red),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginPage(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),
            
          
            ]
          ),
          ))
          );
    
  }

  Future<void> signUpUser(BuildContext context) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailcontroller.text,
        password: passwordcontroller.text,
      );
      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
  }

  _navigateToForget(context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ForgetPassword()),
    );
  }
}
