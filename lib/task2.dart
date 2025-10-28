import 'main.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            // PAGE TITLE
            const Text(
              'Profile',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // PROFILE ICON + NAME
            Container(
              width: 90,
              height: 90,
              decoration: const BoxDecoration(
                color: Color(0xFFFF5B6A),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 60),
            ),
            const SizedBox(height: 10),
            const Text(
              'User full Name',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFFFF5B6A),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            // MENU ITEMS
            Row(
              children: const [
                SizedBox(width: 25),
                Icon(Icons.person_outline, size: 24),
                SizedBox(width: 15),
                Text('My Profile', style: TextStyle(fontSize: 16)),
                Spacer(),
                Icon(Icons.arrow_forward_ios, size: 18),
                SizedBox(width: 25),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: const [
                SizedBox(width: 25),
                Icon(Icons.shopping_bag_outlined, size: 24),
                SizedBox(width: 15),
                Text('My Orders', style: TextStyle(fontSize: 16)),
                Spacer(),
                Icon(Icons.arrow_forward_ios, size: 18),
                SizedBox(width: 25),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: const [
                SizedBox(width: 25),
                Icon(Icons.favorite_border, size: 24),
                SizedBox(width: 15),
                Text('My Favorites', style: TextStyle(fontSize: 16)),
                Spacer(),
                Icon(Icons.arrow_forward_ios, size: 18),
                SizedBox(width: 25),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              children: const [
                SizedBox(width: 25),
                Icon(Icons.settings_outlined, size: 24),
                SizedBox(width: 15),
                Text('Settings', style: TextStyle(fontSize: 16)),
                Spacer(),
                Icon(Icons.arrow_forward_ios, size: 18),
                SizedBox(width: 25),
              ],
            ),

            const SizedBox(height: 30),
            Container(
              height: 1,
              color: Color(0xFFFF5B6A),
              margin: const EdgeInsets.symmetric(horizontal: 25),
            ),
            const SizedBox(height: 25),

            // LOG OUT
            Row(
              children: const [
                SizedBox(width: 25),
                Icon(Icons.logout, size: 24),
                SizedBox(width: 15),
                Text('Log Out', style: TextStyle(fontSize: 16)),
              ],
            ),

            const Spacer(),

            // BOTTOM NAVIGATION
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.home_outlined, size: 26),
                      SizedBox(height: 4),
                      Text('Home', style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.shopping_cart_outlined, size: 26),
                      SizedBox(height: 4),
                      Text('Items', style: TextStyle(fontSize: 13)),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.person_outline,
                        size: 26,
                        color: Color(0xFFFF5B6A),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFFFF5B6A),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // FLOATING BUTTON
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: Color(0xFFFF5B6A),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: const Icon(Icons.shopping_bag, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
