import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
// import '../../deals/ui/deals_page.dart';
// import '../../drops/ui/drops_page.dart';
// import '../../cart/ui/cart_page.dart';
// import '../../orders/ui/orders_page.dart';
// import '../../profile/ui/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int idx = 0;

  final pages = const [
    Center(child: Text("Deals Page")),   // Placeholder 1
    Center(child: Text("Drops Page")),   // Placeholder 2
    Center(child: Text("Cart Page")),    // Placeholder 3
    Center(child: Text("Orders Page")),  // Placeholder 4
    Center(child: Text("Profile Page")), // Placeholder 5
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BharatMart"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Container(
            height: 6,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.saffron, Colors.white, AppColors.indiaGreen],
              ),
            ),
          ),
        ),
      ),
      body: pages[idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        selectedItemColor: AppColors.saffron, // Action highlight
        unselectedItemColor: AppColors.navy,
        onTap: (v) => setState(() => idx = v),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Deals"),
          BottomNavigationBarItem(icon: Icon(Icons.timer), label: "Drops"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
