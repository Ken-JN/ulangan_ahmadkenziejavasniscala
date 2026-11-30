import 'package:get/get.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Models/cart_model.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';

class CartController extends GetxController {
  var keranjang = <CartItem>[].obs;

  var subtotal = 0.0.obs;
  var ppn = 0.0.obs;
  var diskonPersen = 0.obs;
  var diskon = 0.0.obs;
  var totalBayar = 0.0.obs;
  var isCheckout = false.obs;

  void tambahKeKeranjang(MakananModel makanan, int jumlah) {
    bool sudahAda = false;
    for (var item in keranjang) {
      if (item.makanan.namaMakanan == makanan.namaMakanan) {
        item.jumlah += jumlah;
        sudahAda = true;
        break;
      }
    }

    if (!sudahAda) {
      keranjang.add(CartItem(makanan: makanan, jumlah: jumlah));
    }

    keranjang.refresh();
    isCheckout.value = false;
  }

  void tambahQty(int index) {
    keranjang[index].jumlah++;
    keranjang.refresh();
    isCheckout.value = false;
  }

  void kurangQty(int index) {
    if (keranjang[index].jumlah > 1) {
      keranjang[index].jumlah--;
      keranjang.refresh();
    } else {
      keranjang.removeAt(index);
    }
    isCheckout.value = false;
  }

  void hapusItem(int index) {
    keranjang.removeAt(index);
    isCheckout.value = false;
  }

  void checkout() {
    if (keranjang.isEmpty) {
      return;
    }

    double total = 0;
    for (var item in keranjang) {
      total += item.makanan.harga * item.jumlah;
    }

    subtotal.value = total;
    ppn.value = subtotal.value * 0.05;

    if (subtotal.value > 1000000) {
      diskonPersen.value = 30;
    } else if (subtotal.value >= 500000 && subtotal.value <= 1000000) {
      diskonPersen.value = 20;
    } else if (subtotal.value > 200000 && subtotal.value <= 400000) {
      diskonPersen.value = 10;
    } else if (subtotal.value >= 100000 && subtotal.value <= 200000) {
      diskonPersen.value = 5;
    } else {
      diskonPersen.value = 0;
    }

    diskon.value = subtotal.value * (diskonPersen.value / 100);
    totalBayar.value = subtotal.value + ppn.value - diskon.value;
    isCheckout.value = true;
  }
}
