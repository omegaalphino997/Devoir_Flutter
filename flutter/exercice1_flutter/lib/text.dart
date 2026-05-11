import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) { 
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}

class AuthPage extends StatefulWidget {
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  //  changer Login/Register
  bool isRegister = false;

  // Controllers
  TextEditingController nomController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Couleur de fond
      backgroundColor: Color(0xFF1E1E2C),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 320,
            padding: EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Color(0xFF2D2D44),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //  Titre
                Text(
                  isRegister ? "REGISTER" : "LOGIN",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 25),

                //  NOM
                TextField(
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[a-zA-Z\s]'),
                        ),
                      ],
                      controller: nomController,

                  keyboardType: TextInputType.name,

                  style: TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Nom",
                    hintStyle: TextStyle(color: Colors.white70),

                    prefixIcon:
                        Icon(Icons.person, color: Colors.white),

                    filled: true,
                    fillColor: Color(0xFF3B3B58),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // EMAIL
                TextField(
                  controller: emailController,

                  keyboardType: TextInputType.emailAddress,

                  style: TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Email",
                    hintStyle: TextStyle(color: Colors.white70),

                    prefixIcon:
                        Icon(Icons.email, color: Colors.white),

                    filled: true,
                    fillColor: Color(0xFF3B3B58),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // PASSWORD
                TextField(
                  controller: passwordController,

                  obscureText: true,

                  keyboardType: TextInputType.visiblePassword,

                  style: TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: TextStyle(color: Colors.white70),

                    prefixIcon:
                        Icon(Icons.lock, color: Colors.white),

                    filled: true,
                    fillColor: Color(0xFF3B3B58),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                // Confirm Password seulement en mode Register
                if (isRegister)
                  TextField(
                    controller: confirmController,

                    obscureText: true,

                    keyboardType: TextInputType.visiblePassword,

                    style: TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      hintText: "Confirm Password",
                      hintStyle:
                          TextStyle(color: Colors.white70),

                      prefixIcon:
                          Icon(Icons.lock_outline,
                              color: Colors.white),

                      filled: true,
                      fillColor: Color(0xFF3B3B58),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                SizedBox(height: 25),

                //  Bouton Login/Register
                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: () {},

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFE91E63),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    child: Text(
                      isRegister ? "REGISTER" : "LOGIN",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15),

                //  changer mode
                TextButton(
                  onPressed: () {
                    setState(() {
                      isRegister = !isRegister;
                    });
                  },

                  child: Text(
                    isRegister
                        ? "Already have an account? Login"
                        : "Don't have an account? Register",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}