import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TextField Example',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
      ),
      home: const UserInputExample(),
    );
  }
}

class UserInputExample extends StatefulWidget {
  const UserInputExample({super.key});

  @override
  State<UserInputExample> createState() => _UserInputExampleState();
}

class _UserInputExampleState extends State<UserInputExample> {
  final TextEditingController _usernameController =
      TextEditingController();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _isObscure = true;

  bool _isSuccess = false;

  String _selectedGender = 'Laki-laki';

  String _currentUsername =
      "[Nama Pengguna akan muncul di sini]";

  String _currentEmail = "";

  String _currentGender = "";

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Fungsi Login
  void _handleLogin() {
    setState(() {
      // Validasi username
      if (_usernameController.text.trim().isEmpty) {
        _currentUsername =
            "Peringatan: Username tidak boleh kosong!";
        _currentEmail = "";
        _currentGender = "";
        _isSuccess = false;
        return;
      }

      // Validasi password
      if (_passwordController.text.length < 6) {
        _currentUsername =
            "Peringatan: Password minimal 6 karakter!";
        _currentEmail = "";
        _currentGender = "";
        _isSuccess = false;
        return;
      }

      // Jika semua valid
      _currentUsername =
          "Selamat datang, ${_usernameController.text}!";

      _currentEmail = _emailController.text;

      _currentGender = _selectedGender;

      _isSuccess = true;
    });
  }

  // Fungsi Reset
  void _resetForm() {
    setState(() {
      _usernameController.clear();
      _emailController.clear();
      _passwordController.clear();

      _currentUsername =
          "[Nama Pengguna akan muncul di sini]";

      _currentEmail = "";

      _currentGender = "";

      _selectedGender = 'Laki-laki';

      _isSuccess = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Formulir berhasil dibersihkan!"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Input Example'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // =========================
              // CARD FORM LOGIN
              // =========================
              Container(
                width: 350,
                padding: const EdgeInsets.all(20.0),

                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade400,
                    width: 1.5,
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,

                  children: [
                    const Text(
                      'Login Form',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // =========================
                    // USERNAME
                    // =========================
                    TextField(
                      controller: _usernameController,

                      decoration: const InputDecoration(
                        labelText: 'Username',
                        hintText: 'Masukkan nama pengguna',
                        border: OutlineInputBorder(),

                        contentPadding:
                            EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // =========================
                    // EMAIL
                    // =========================
                    TextField(
                      controller: _emailController,

                      keyboardType:
                          TextInputType.emailAddress,

                      decoration: const InputDecoration(
                        labelText: 'Email',
                        hintText: 'Masukkan email',

                        prefixIcon: Icon(
                          Icons.email,
                        ),

                        border: OutlineInputBorder(),

                        contentPadding:
                            EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // =========================
                    // PASSWORD
                    // =========================
                    TextField(
                      controller: _passwordController,

                      obscureText: _isObscure,

                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: 'Masukkan password',

                        border:
                            const OutlineInputBorder(),

                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),

                        suffixIcon: IconButton(
                          icon: Icon(
                            _isObscure
                                ? Icons
                                    .visibility_off_outlined
                                : Icons
                                    .visibility_outlined,

                            color:
                                Colors.grey.shade700,
                          ),

                          onPressed: () {
                            setState(() {
                              _isObscure =
                                  !_isObscure;
                            });
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // =========================
                    // JENIS KELAMIN
                    // =========================
                    const Text(
                      'Jenis Kelamin',

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    RadioListTile<String>(
                      title:
                          const Text('Laki-laki'),

                      value: 'Laki-laki',

                      groupValue:
                          _selectedGender,

                      onChanged: (value) {
                        setState(() {
                          _selectedGender =
                              value!;
                        });
                      },
                    ),

                    RadioListTile<String>(
                      title:
                          const Text('Perempuan'),

                      value: 'Perempuan',

                      groupValue:
                          _selectedGender,

                      onChanged: (value) {
                        setState(() {
                          _selectedGender =
                              value!;
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    // =========================
                    // TOMBOL LOGIN
                    // =========================
                    ElevatedButton(
                      onPressed: _handleLogin,

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF2C4378),

                        foregroundColor:
                            Colors.white,

                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 14,
                        ),

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                        ),
                      ),

                      child: const Text(
                        'Login',

                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // CARD HASIL
              // =========================
              AnimatedContainer(
                duration:
                    const Duration(milliseconds: 400),

                width: 350,

                padding:
                    const EdgeInsets.all(16.0),

                decoration: BoxDecoration(
                  color: _isSuccess
                      ? Colors.green.shade100
                      : Colors.red.shade100,

                  borderRadius:
                      BorderRadius.circular(8),

                  border: Border.all(
                    color: _isSuccess
                        ? Colors.green
                        : Colors.red,
                    width: 1.5,
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Current Username:',

                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      _currentUsername,

                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),

                    if (_isSuccess) ...[
                      const SizedBox(height: 12),

                      Text(
                        'Email: $_currentEmail',

                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Jenis Kelamin: $_currentGender',

                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // =========================
      // FLOATING ACTION BUTTON
      // =========================
      floatingActionButton:
          FloatingActionButton(
        onPressed: _resetForm,

        backgroundColor: Colors.blue,

        shape: const CircleBorder(),

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}