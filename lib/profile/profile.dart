import 'package:flutter/material.dart';

import '../login/forget_password.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  // crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 50),
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage("assets/appgirl.jpg"),
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: Text(
                "Personal Details",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("First Name"),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),

                        hintText: "Name",

                        contentPadding: EdgeInsets.all(10.0),
                        errorStyle: TextStyle(color: Colors.red),
                      ),
                    ),
                    Text("Last Name"),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),

                        hintText: "Name",
                        alignLabelWithHint: bool.fromEnvironment(
                          AutofillHints.email,
                        ),
                        contentPadding: EdgeInsets.all(10.0),
                        errorStyle: TextStyle(color: Colors.red),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "SUMBMIT",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Text("Mobile Number"),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "+918989550194",
                        prefixIcon: Icon(Icons.phone),
                        suffixIcon: TextButton(
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          onPressed: () {},
                          child: Text("Update"),
                        ),
                      ),
                    ),
                    Text("Email ID"),
                    TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: "rahul@gmail.com",
                        prefixIcon: Icon(Icons.email),
                        suffixIcon: TextButton(
                          onPressed: () {},
                          child: Text("Verify"),
                        ),
                      ),
                    ),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "change Password",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ),
                    Divider(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
