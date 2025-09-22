import 'package:flutter/material.dart';
import 'home_page.dart';

// MyApp adalah StatelessWidget, ini adalah titik masuk untuk aplikasi Anda.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

// LoginPage adalah StatefulWidget karena akan mengelola state dari input text field.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // TextEditingController digunakan untuk mengontrol input dari TextField.
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // Variable untuk mengontrol visibilitas password
  bool _isObscure = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final username = _usernameController.text;
    final password = _passwordController.text;

    if (username.isEmpty || password.isEmpty) {
      // Tampilkan SnackBar jika ada kesalahan
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan isi semua kolom!'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      // Jika validasi berhasil, navigasi ke halaman beranda
      debugPrint('Login with Username: $username');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ArtGallery(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 237, 210, 242),
              Color.fromARGB(255, 189, 148, 239),
              Color.fromARGB(255, 94, 29, 179),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - 
                          MediaQuery.of(context).padding.top - 
                          MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const SizedBox(height: 10),
                    const Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Welcome to NoxGallery",
                        style: TextStyle(color: Color.fromARGB(255, 18, 84, 165), fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Center(
                        child: Image.asset(
                          'bengal.png',
                          height: 250,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Flexible(
                      child: Center(
                        child : ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: 600, // Batasi lebar maksimum untuk layar besar
                          ),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.9,
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: const BoxDecoration(
                              color: Color.fromARGB(100, 227, 223, 245),
                              borderRadius: BorderRadius.all(Radius.circular(30)),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(23),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const SizedBox(height: 20),
                                  _buildUsernameField(
                                    controller: _usernameController,
                                    hintText: "Username",
                                  ),
                                  const SizedBox(height: 10),
                                  _buildPasswordField(
                                    controller: _passwordController,
                                    hintText: "Password",
                                  ),
                                  const SizedBox(height: 10),
                                  _buildLoginButton(),
                                  const SizedBox(height: 15),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget helper untuk membuat TextField
  Widget _buildUsernameField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 252, 219, 235),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromARGB(255, 12, 54, 153)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 252, 219, 235),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color.fromARGB(255, 12, 54, 153)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: TextField(
          controller: controller,
          obscureText: _isObscure,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hintText,
            hintStyle: const TextStyle(color: Colors.grey),
            suffixIcon: IconButton(
              icon: Icon(
                _isObscure ? Icons.visibility : Icons.visibility_off,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              },
            ),
          ),
        ),
      ),
    );
  }

  // Widget helper untuk tombol Login
  Widget _buildLoginButton() {
    return GestureDetector(
      onTap: _handleLogin,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: const Color(0xFF820F0F),
        ),
        child: const Center(
          child: Text(
            "Login",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}