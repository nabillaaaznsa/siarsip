import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var isLoading = false.obs;
  final tempStorage = GetStorage();

  void login() async {
    // 1. Validasi form kosong ditaruh di awal
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Email dan Password tidak boleh kosong!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      // Matikan loading setelah mendapat respons dari server
      isLoading.value = false;

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        tempStorage.write('username', responseBody['user']['name']);
        tempStorage.write('email', responseBody['user']['email']);
        tempStorage.write('token', responseBody['access_token']);
        
        Get.snackbar(
          "Success",
          "Selamat Datang, " + responseBody['user']['name'],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white
        );
        
        // 2. Diubah ke '/main' agar masuk ke halaman dengan 3 tab navbar
        Get.offAllNamed('/main');
        
      } else {
        Get.snackbar(
          "Error",
          "Login Gagal! " + (responseBody['message'] ?? 'Terjadi kesalahan'),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white
        );
      }
    } catch (e) {
      isLoading.value = false;
      print(e);
      Get.snackbar(
        "Error",
        "Terjadi kesalahan koneksi ke server",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white
      );
    }
  }
}