
import 'package:flutter/material.dart';
import 'package:widgwt_sederhana/RegisterPage.dart';

// void main() {
//   runApp(const MyApp());
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Flutter',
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
  // Controller untuk username dan password
  final TextEditingController usernameController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool _isPasswordVisible = false;

  // Fungsi login
  void login() {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    // Jika username dan password kosong
    if (username.isEmpty && password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username dan password wajib diisi!'),
        ),
      );
      return;
    }

    // Jika username kosong
    if (username.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username wajib diisi!'),
        ),
      );
      return;
    }

    // Jika password kosong
    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password wajib diisi!'),
        ),
      );
      return;
    }

    // Login mahasiswa atau admin
    if ((username == 'mahasiswa' && password == '2401162013') ||
        (username == 'admin' && password == '12345')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login berhasil!'),
        ),
      );
      return;
    }

    // Jika username atau password salah
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Username atau password salah!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: const Text('Menu Login'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                // GAMBAR
                Image.network(
                  'https://lh3.googleusercontent.com/grass-cs/ACvplmPdiDAu7gIEI1A0JQVCuZ041ZljxmWsN1ypXMedMs5gOlgi0HyhkP5OTwI_1E8LvbUmHFIRgvJ6ty_TvbcZNqVjfVjbIF1hAWEC2z1O-egxbwcBrMJMigj9h3lApbmdFRGqleILMA=w289-h312-n-k-no',
                  width: 180,
                  height: 150,
                  fit: BoxFit.cover,

                  // Jika gambar gagal ditampilkan
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.image_not_supported,
                      size: 100,
                    );
                  },
                ),

                const SizedBox(height: 20),

                // JUDUL
                const Text(
                  'Selamat datang',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // TEKS
                const Text(
                  'Silakan Login untuk masuk ke aplikasi',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 30),

                // USERNAME
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: 'username',
                    hintText: 'Masukkan username',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // PASSWORD
                TextField(
                  controller: passwordController,
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Masukkan password',
                    prefixIcon: const Icon(Icons.lock),

                    // ICON MATA
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible =
                              !_isPasswordVisible;
                        });
                      },
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // TOMBOL LOGIN
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: login,
                    child: const Text(
                      'login',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // TEKS BAWAH
                const Text(
                  'Belum mempunyai akun?',
                  style: TextStyle(fontSize: 14),
                ),

                // DAFTAR SEKARANG
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const RegisterPage(),
                      ),
                    );
                  },
                  child: const Text('Daftar sekarang'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
