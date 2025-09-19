import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login',
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  String _emailPreview = '';
  String _passPreview = '';

  final String emailV = "kk@gmail.com";
  final String passV = "12345";

  bool emailError = false;
  bool passError = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void login() {
    final email = emailCtrl.text.trim();
    final pass = passCtrl.text;

    final emailOK = email == emailV;
    final passOK = pass == passV;
    final ok = emailOK && passOK;

    setState(() {
      emailError = !emailOK;
      passError = !passOK;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'Connexion réussie' : 'Connexion échouée')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion')),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Center(
          // centre le bloc
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                SizedBox(
                  // width: 300,
                 child: Column(
                  children: [
                    Image.asset(
                  'assets/images/img1.jpg',
                  width: 300,
                  fit: BoxFit.cover,
                ),
                  ],
                 ),
                ),
                const SizedBox(height: 6),
                Text('Email: $_emailPreview'),
                Text('Mot de passe: $_passPreview'),
                const Divider(height: 4),
                const Icon(
                  Icons.person,
                  size: 50,
                  color: Color.fromARGB(255, 20, 54, 21),
                ),

                TextField(
                  controller: emailCtrl,
                  keyboardType: TextInputType.emailAddress,

                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: const OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: emailError ? Colors.red : Colors.black,
                        width: 1,
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: emailError ? Colors.red : Colors.black,
                        width: 2,
                      ),
                    ),
                  ),
                  onChanged: (v) => setState(() {
                    _emailPreview = v;
                    if (emailError) emailError = false;
                  }),
                ),
                const SizedBox(height: 5),

                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Mot de passe',
                    border: const OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: passError ? Colors.red : Colors.black,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: passError ? Colors.red : Colors.black,
                        width: 2,
                      ),
                    ),
                  ),
                  onChanged: (v) => setState(() {
                    _passPreview = v;
                    if (passError) passError = false;
                  }),
                  // onSubmitted: (_) => login(),
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: login,
                  child: const Text('Se connecter'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
