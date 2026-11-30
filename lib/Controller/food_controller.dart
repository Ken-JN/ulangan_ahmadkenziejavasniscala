import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';

class FoodController extends GetxController {
  late MakananModel makanan;
  TextEditingController txtJumlah = TextEditingController(text: "1");

  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var totalBayar = 0.0.obs;
  var isCalculated = false.obs;

  @override
  void onInit() {
    super.onInit();
    makanan = Get.arguments;
  }

  void tambahJumlah() {
    if (txtJumlah.text.isEmpty) {
      txtJumlah.text = "1";
      return;
    }
    int current = int.parse(txtJumlah.text);
    current++;
    txtJumlah.text = current.toString();
  }

  void kurangJumlah() {
    if (txtJumlah.text.isEmpty) {
      txtJumlah.text = "1";
      return;
    }
    int current = int.parse(txtJumlah.text);
    if (current > 1) {
      current--;
      txtJumlah.text = current.toString();
    }
  }

  void hitung() {
    if (txtJumlah.text.isEmpty) {
      return;
    }

    int jumlah = int.parse(txtJumlah.text);
    if (jumlah <= 0) {
      return;
    }

    subtotal.value = makanan.harga * jumlah;
    ppn.value = subtotal.value * 0.05;
    totalBayar.value = subtotal.value + ppn.value;
    isCalculated.value = true;
  }
}
