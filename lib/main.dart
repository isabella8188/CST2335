import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
//
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});





  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String imageSource = "images/question mark.png";





  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: const Text("Login Lab"),
      ),
        body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              TextField(
              controller: _loginController,
              decoration: const InputDecoration(
                labelText: 'Login name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
            ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    String password = _passwordController.text;
                    setState(() {
                      if (password == "ASDF") {
                        imageSource = "images/light bulb.png";
                      } else {
                        imageSource = "images/stop.png";
                      }
                    });
                  },
                  child: const Text("Login"),
                ),
                const SizedBox(height: 20),
                Semantics(
                  label: imageSource.contains("light bulb")
                      ? "Light bulb"
                      : imageSource.contains("stop")
                      ? "Stop sign"
                      : "Question mark",
                  child: Image.asset(
                    imageSource,
                    width: 300,
                    height: 300,
                  ),
                ),
              ],
            ),
        ),
    );
  }
}
