import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simaru/controllers/main_controller.dart';
import 'package:simaru/pages/dashboard_page.dart';
import 'package:simaru/pages/profile_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi MainController
    final MainController controller = Get.put(MainController());

    // Daftar tepat 3 halaman: Dashboard, Booking, Profile
    final List<Widget> pages = [
      const DashboardPage(), // Tab 0: Dashboard
      const Center(
        child: Text(
          'Halaman Booking',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ), // Tab 1: Booking
      const ProfilePage(),   // Tab 2: Profile
    ];

    return Scaffold(
      // Menampilkan halaman sesuai tab yang aktif
      body: Obx(() => pages[controller.currentIndex.value]),
      
      // Bottom Navigation Bar persis 3 item saja
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.indigo,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_rounded),
              label: 'Booking',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}