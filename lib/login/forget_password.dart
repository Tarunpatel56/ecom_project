import 'package:ecom/login/login_page.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});
  final TextEditingController emailcontroller = TextEditingController();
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
                  'Forgot\npassword?',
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
                  hint: Text("Enter your email address "),
                  prefixIcon: Icon(Icons.email),
                ),
                cursorColor: Colors.black,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    '* We will send you a message to set or reset \n  your new password',
                  ),
                ],
              ),
              SizedBox(height: 80),
              SizedBox(
                width: 450,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      print("navigate next");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: Text(
                    'Submit',
                    style: TextStyle(color: Colors.white, fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Row(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("If you Remember Password"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Text(
                      "Click Here",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
