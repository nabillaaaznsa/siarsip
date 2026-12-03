import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class MainController extends GetxController {
  // Variabel reaktif untuk menyimpan index tab aktif (default 0 / Dashboard)
  var currentIndex = 0.obs;

  // Variabel reaktif untuk data slice user profile (Sesuai Soal 2)
  var username = ''.obs;
  var email = ''.obs;
  var isLoading = false.obs;
  
  final tempStorage = GetStorage();

  @override
  void onInit() {
    super.onInit();
    loadUserDataFromStorage();
    fetchUserProfile(); // Mengambil data dari endpoint /api/user
  }

  // Fungsi untuk mengubah index saat tab di navbar bawah diklik
  void changeTab(int index) {
    currentIndex.value = index;
  }

  // 1. Memuat data awal dari penyimpanan lokal GetStorage
  void loadUserDataFromStorage() {
    username.value = tempStorage.read('username') ?? 'John Mobbin';
    email.value = tempStorage.read('email') ?? 'john.mobbin@email.com';
  }

  // 2. Mengambil data user dari endpoint /api/user
  void fetchUserProfile() async {
    try {
      isLoading.value = true;
      String? token = tempStorage.read('token');

      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/user'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        // Menyesuaikan struktur JSON dari Laravel
        username.value = data['name'] ?? data['user']?['name'] ?? username.value;
        email.value = data['email'] ?? data['user']?['email'] ?? email.value;

        // Simpan pembaruan ke storage lokal
        tempStorage.write('username', username.value);
        tempStorage.write('email', email.value);
      }
    } catch (e) {
      print('Gagal mengambil data user: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Fungsi Logout
  void logout() {
    tempStorage.erase();
    Get.offAllNamed('/login');
  }
}