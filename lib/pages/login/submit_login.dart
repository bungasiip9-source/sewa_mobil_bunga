import 'package:flutter/material.dart';
import '../main_page.dart'; // Import halaman utama

class SubmitLogin extends StatelessWidget {
  const SubmitLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: MediaQuery.of(context).size.width - 24,
      child: ElevatedButton(
        onPressed: () {
          // Pindah ke MainPage dan hapus riwayat halaman sebelumnya (biar gak bisa di-back ke login)
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => MainPage()),
            (route) => false
          );
        },
        child: Text(
          "Login",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue[900],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}