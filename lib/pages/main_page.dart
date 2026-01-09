import 'package:flutter/material.dart';
import './beranda/beranda_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState(); // Menggunakan _MainPageState
}

// Tambahkan garis bawah (_) di depan nama class ini
class _MainPageState extends State<MainPage> {
  int pageIndex = 0;

  List<Widget> pageList = [
    BerandaPage(),
    Center(child: Text("Halaman Order", style: TextStyle(fontSize: 40))),
    Center(child: Text("Halaman Profil", style: TextStyle(fontSize: 40))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pageList[pageIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: pageIndex,
        onTap: (index) {
          setState(() {
            pageIndex = index;
          });
        },
        items: [
          barItem(Icons.home, "Beranda"),
          barItem(Icons.wallet, "Order"),
          barItem(Icons.account_circle_outlined, "Profil"),
        ],
      ),
    );
  }

  BottomNavigationBarItem barItem(IconData iconData, String title) {
    return BottomNavigationBarItem(icon: Icon(iconData), label: title);
  }
}