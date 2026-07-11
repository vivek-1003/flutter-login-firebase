import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login/authentication/login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool passwordShow = true;
  bool confirmPasswordShow = true;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pinkAccent,


      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: formKey,
            child: Padding(
              padding: const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 20),
              child: Container(
                width: 400,
                height: 600,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(21),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
        
                      Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.pinkAccent.shade700,
                        ),
                      ),
        
                      const SizedBox(height: 5),
        
                      Text(
                        "Register to get started",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          letterSpacing: 1,
                        ),
                      ),
        
                      const SizedBox(height: 25),
        
                      /// Name
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.person),
                          hintText: "Enter your name",
                          border: OutlineInputBorder(),
                        ),
                      ),
        
                      const SizedBox(height: 15),
        
                      /// Email
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          hintText: "Enter your email",
                          border: OutlineInputBorder(),
                        ),
                      ),
        
                      const SizedBox(height: 15),
        
                      /// Password
                      TextFormField(
                        controller: passwordController,
                        obscureText: passwordShow,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock),
                          hintText: "Enter your password",
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              passwordShow
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                passwordShow = !passwordShow;
                              });
                            },
                          ),
                        ),
                      ),
        
                      const SizedBox(height: 15),
        
                      /// Confirm Password
                      TextFormField(
                        controller: confirmPasswordController,
                        obscureText: confirmPasswordShow,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline),
                          hintText: "Confirm password",
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              confirmPasswordShow
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                confirmPasswordShow =
                                    !confirmPasswordShow;
                              });
                            },
                          ),
                        ),
                      ),
        
                      const SizedBox(height: 20),
        
                      Row(
                        children: [
                          const Text("Already have an account?"),
                          TextButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Login()));
                            },
                            child: const Text("Login"),
                          ),
                        ],
                      ),
        
                      const SizedBox(height: 10),
        
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(200, 50),
                          backgroundColor: Colors.blue,
                        ),
                          onPressed: () async {
                                      String email = emailController.text.trim();
                                      String password = passwordController.text.trim();
                                    
                                      if (email.isEmpty || password.isEmpty) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Please fill in all fields"),
                                          ),
                                        );
                                        return;
                                      }
                                    
                                      try {
                                        await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                          email: email,
                                          password: password,
                                        );
                                    
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Registration successful!"),
                                          ),
                                        );
                                    
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => const Login(),
                                          ),
                                        );
                                      } on FirebaseAuthException catch (e) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(e.message ?? "Registration failed"),
                                          ),
                                        );
                                      } catch (e) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString()),
                                          ),
                                        );
                                      }
                                    },
                        child: const Text(
                          "Register",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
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