import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main () {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:AuthPage(),
    );
  }
}

class AuthPage extends StatefulWidget {
  @override
  State<AuthPage> createState() =>_AuthPageState();
}

class _AuthPageState extends State<AuthPage>{
  bool isRegister = false;

  TextEditingController nomController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: Color(0xFF1E1E2C),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width:320,
            padding: EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Color(0xFF2D2D44),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0,5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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

              ],
            )
          ),

        ),
      ),
    );
  }
}
