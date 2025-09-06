import 'package:ecom/home_page/home_screen.dart';
import 'package:ecom/home_page/main_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../home_page/home_page.dart';
import 'create_screen.dart';
import 'forget_password.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool hidePassword = true;
  final TextEditingController emailcontroller = TextEditingController();

  final TextEditingController passwordcontroller = TextEditingController();

  final formKey = GlobalKey<FormState>();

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
                  'Welcome \nBack!',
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

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => ForgetPassword()),
                    );
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.redAccent, fontSize: 12),
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
              SizedBox(height: 80),

              SizedBox(
                width: 450,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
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
                    'Login',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 5),

              SizedBox(height: 50),
              Align(alignment: Alignment.center),
              Text("- OR Continue with -"),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      googleLoginFun();
                    },
                    icon: Image.asset('assets/Google.png'),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );
                    },
                    icon: Image.asset('assets/apple.png'),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset('assets/Facebook.png'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  text: "Create An Account ",
                  style: TextStyle(color: Colors.black),
                  children: [
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(
                        color: Colors.redAccent,
                        textBaseline: TextBaseline.alphabetic,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateScreen(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> emailPassLogin(BuildContext context) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailcontroller.text,
            password: passwordcontroller.text,
          );

      print(userCredential.user?.email);

      _navigateToLogin(context);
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

  googleLoginFun() async {
    const List<String> scopes = <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ];

    final GoogleSignIn signIn = GoogleSignIn.instance;

    await signIn.initialize(
      clientId:
          "91144555950-f0vi2n3bahrta3q2mcsh146t04o8iefm.apps.googleusercontent.com",
    );
    final GoogleSignInAccount user = await signIn.authenticate(
      scopeHint: scopes,
    );
    print("==========================");

    print(user.displayName);
    print(user.photoUrl);

    print(user.email);
    _navigateToLogin(context);
    print("==========================");
  }

  _navigateToLogin(context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MainScreen()),
      (route) {
        return false;
      },
    );
  }
}
