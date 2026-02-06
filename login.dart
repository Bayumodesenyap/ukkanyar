import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isAdmin = false; // Toggle antara Admin dan User
  
  // Controller untuk menangkap input
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _uniqueCodeController = TextEditingController();

  void _handleLogin() {
    if (isAdmin) {
      // Logika Login Admin
      if (_emailController.text == "admin@mail.com" && _passwordController.text == "admin123") {
        print("Admin Berhasil Login");
        // Navigasi ke Dashboard Admin
      } else {
        _showError("Email atau Password Admin Salah");
      }
    } else {
      // Logika Login User (Contoh: kode harus '7890')
      if (_uniqueCodeController.text == "7890") {
        print("User Berhasil Login");
        // Navigasi ke Dashboard User
      } else {
        _showError("Kode Unik Tidak Valid");
      }
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isAdmin ? "Admin Login" : "User Login",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(isAdmin ? "Masuk dengan akun pengelola" : "Masukkan kode akses Anda"),
              SizedBox(height: 30),

              // Form Input Dinamis
              if (isAdmin) ...[
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: "Email Admin", border: OutlineInputBorder()),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: "Password", border: OutlineInputBorder()),
                ),
              ] else ...[
                TextField(
                  controller: _uniqueCodeController,
                  decoration: InputDecoration(
                    labelText: "Kode Unik",
                    hintText: "Contoh: ABC-123",
                    border: OutlineInputBorder(),
                  ),
                ),
              ],

              SizedBox(height: 25),
              
              // Tombol Login
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _handleLogin,
                  child: Text("MASUK"),
                ),
              ),

              // Toggle Switch Admin/User
              TextButton(
                onPressed: () => setState(() => isAdmin = !isAdmin),
                child: Text(isAdmin ? "Login sebagai User Biasa" : "Login sebagai Admin"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}