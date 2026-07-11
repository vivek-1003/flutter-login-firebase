import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login/authentication/homescreen.dart';
import 'package:login/authentication/registration.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool passwordshow = true;
  var emailcontroller = TextEditingController();
  var passwordcontroller = TextEditingController();
  final Key formkey=GlobalKey();
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent,
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formkey,
            child: Padding(
             padding: const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 20),
              child: Container(
                width: 400,
                height: 480,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(21),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     Text(
        "Welcome Back",
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.pinkAccent.shade700,
        ),
            ),
            SizedBox(height: 5),
            Text(
        "Sign in to continue",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey[600],
          letterSpacing: 1,
        ),
            ),
                
                      SizedBox(
                        height: 20,
                      ),
        
                       TextFormField(
                        controller: emailcontroller,
                        decoration: InputDecoration(
                          hint: Row( // Expects any Widget
                                  children: [
                                     Icon(Icons.email, size: 16, color: Colors.grey),
                                           SizedBox(width: 4),
                                            Text('Enter your email', style: TextStyle(color: Colors.grey)),
                                            ],
                                  ),
                          border: OutlineInputBorder()
                        ),
                       ),
        
        
                       SizedBox(
                        height: 20,
                       ),
        
                           TextFormField(
                            controller: passwordcontroller,
                            obscureText: passwordshow,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: (){
                                 setState(() {
                                      passwordshow =! passwordshow;
                                 });
                            },
                             icon:Icon(Icons.remove_red_eye)),
                          hint: Row( // Expects any Widget
                                  children: [
                                     Icon(Icons.lock, size: 16, color: Colors.grey),
                                           SizedBox(width: 4),
                                            Text('Enter your password', style: TextStyle(color: Colors.grey)),
                                            ],
                                  ),
                          border: OutlineInputBorder()
                        ),
                       ),
                       SizedBox(
                        height: 20,
                       ),
        
                       Row(
                        children: [
                          TextButton(
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Register()));
                            },
                             child: Text("Dont have an acount..  ! gerister here"))
                        ],
                       ),
        
                       SizedBox(
                        height: 20,
                       ),
        
                       ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            fixedSize:const Size(200, 50),
                            backgroundColor: Colors.blue,
                          ),
                       onPressed: () async {
                                         String email = emailcontroller.text.trim();
                                         String password = passwordcontroller.text.trim();
                                       
                                         if (email.isEmpty || password.isEmpty) {
                                           ScaffoldMessenger.of(context).showSnackBar(
                                             const SnackBar(
                                               content: Text("Please fill in all fields"),
                                             ),
                                           );
                                           return;
                                         }
                                       
                                         try {
                                           await FirebaseAuth.instance.signInWithEmailAndPassword(
                                             email: email,
                                             password: password,
                                           );
                                       
                                           Navigator.pushReplacement(
                                             context,
                                             MaterialPageRoute(
                                               builder: (context) => Homescreen(),
                                             ),
                                           );
                                         } on FirebaseAuthException catch (e) {
                                           ScaffoldMessenger.of(context).showSnackBar(
                                             SnackBar(
                                               content: Text(e.message ?? "Login failed"),
                                             ),
                                           );
                                         } catch (e) {
                                           ScaffoldMessenger.of(context).showSnackBar(
                                             SnackBar(
                                               content: Text(e.toString()),
                                             ),
                                           );
                                         }
                                       }
                        , child: Text("Login...", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),))
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}