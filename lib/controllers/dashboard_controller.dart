import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:simaru/binding/dashboard.dart'; // Sesuaikan lokasi model kamu

class DashboardController extends GetxController {
  final tempStorage = GetStorage();

  // Menyimpan indeks tab yang sedang aktif
  var tabIndex = 0.5.toInt().obs; // atau var tabIndex = 0.obs;

  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;

  final isLoading = false.obs;
  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final tersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();

    token.value = tempStorage.read('token') ?? '';
    username.value = tempStorage.read('username') ?? '';
    email.value = tempStorage.read('email') ?? '';

    dashboard();
  }

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }

  void dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);

        // PERBAIKAN UTAMA: Ambil isi di dalam objek 'data'
        if (responseBody['success'] == true && responseBody['data'] != null) {
          final DashboardModel data = DashboardModel.fromJson(responseBody['data']);

          totalUser.value = data.totalUser;
          totalRuangan.value = data.totalRuangan;
          totalBooking.value = data.totalBooking;
          tersedia.value = data.ruanganTersedia;
        }
      }
    } catch (e) {
      print('Error dashboard: $e');
    } finally {
      isLoading.value = false;
    }
  }
}