import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void printakadata() {
    print(email.text);
    print(password.text);
    email.clear();
    password.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 40, right: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            SizedBox(width: double.infinity),

            Text(
              "Login",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w400),
            ),

            TextField(
              controller: email,
              onChanged: (value) {
                setState(() {});
              },

              decoration: InputDecoration(
                hintText: "Your Email",
                labelText: "Enter Your Email",
                border: OutlineInputBorder(),

                suffixIcon: email.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          email.clear();
                          setState(() {});
                        },
                        icon: Icon(Icons.close),
                      )
                    : null,
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: password,
              onChanged: (value) {
                setState(() {});
              },
              obscureText: !isPasswordVisible,

              decoration: InputDecoration(
                hintText: "Your Password",
                labelText: "Enter Your Password",

                border: OutlineInputBorder(),

                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            SizedBox(height: 5),
            ElevatedButton(
              onPressed: () {
                printakadata();
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
