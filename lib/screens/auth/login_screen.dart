
import 'package:flutter/material.dart';
import '../../services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../utils/role_redirect.dart';
import 'register_screen.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formkey = GlobalKey<FormState>();
  bool isLoading = false;

  final usernameCont = TextEditingController();
  final passcont = TextEditingController();

  @override
  void dispose() {
    usernameCont.dispose();
    passcont.dispose();
    super.dispose();
  }

  Future<void> loginUser() async {
    if (!_formkey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      final response = await ApiService.post(
        'auth/login',
        {
          'email': usernameCont.text.trim(),
          'password': passcont.text,
        },
      );

      final token = response['token'];
      final user = response['user'];

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('token', token);
      await prefs.setString('role', user['role']);
      await prefs.setString('username', user['name']);

      if (!mounted) return;

      print('Login berhasil');
      print('Nama: ${user['name']}');
      print('Role: ${user['role']}');

      RoleRedirect.navigate(context, user['role']);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Widget _formwidget() {
    return Form(
      key: _formkey,
      child: Column(
        children: [
          TextFormField(
            controller: usernameCont,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              hintText: 'Masukkan email',
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email tidak boleh kosong';
              }
              return null;
            },
          ),

          const SizedBox(height: 20),

          TextFormField(
            controller: passcont,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              hintText: 'Masukkan password',
              prefixIcon: Icon(Icons.lock),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Password tidak boleh kosong';
              }
              return null;
            },
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isLoading ? null : loginUser,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Login'),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Belum punya akun?'),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterScreen(),
                    ),
                  );
                },
                child: const Text('Register di sini'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF9F3),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/img/ricebowl.png',
                  height: 100,
                ),

                const Text(
                  'Login ke RacikRasa',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  color: Colors.white,
                  margin: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 25,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _formwidget(),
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
