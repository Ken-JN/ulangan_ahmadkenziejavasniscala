import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';

class FoodController extends GetxController {
  late MakananModel makanan;
  TextEditingController txtJumlah = TextEditingController(text: "1");

  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var diskonPersen = 0.obs;
  var diskon = 0.0.obs;
  var totalBayar = 0.0.obs;
  var jumlahBeli = 0.obs;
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

    if (subtotal.value > 1000000) {
      diskonPersen.value = 30;
    } else if (subtotal.value >= 500000 && subtotal.value <= 1000000) {
      diskonPersen.value = 20;
    } else if (subtotal.value > 200000 && subtotal.value < 500000) {
      diskonPersen.value = 10;
    } else if (subtotal.value >= 100000 && subtotal.value <= 200000) {
      diskonPersen.value = 5;
    } else {
      diskonPersen.value = 0;
    }

    jumlahBeli.value = jumlah;
    diskon.value = subtotal.value * (diskonPersen.value / 100);
    totalBayar.value = subtotal.value + ppn.value - diskon.value;
    isCalculated.value = true;
  }
}
