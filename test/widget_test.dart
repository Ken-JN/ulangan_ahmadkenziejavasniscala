import 'package:flutter_test/flutter_test.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Controller/cart_controller.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Controller/food_controller.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';

void main() {
  final nasiGoreng = MakananModel(
    namaMakanan: 'Nasi Goreng Spesial',
    harga: 25000,
    deskripsiMakanan: 'Nasi goreng spesial',
    gambar: '',
  );

  final ayamBakar = MakananModel(
    namaMakanan: 'Ayam Bakar Madu',
    harga: 30000,
    deskripsiMakanan: 'Ayam bakar madu',
    gambar: '',
  );

  group('FoodController Bayar Langsung', () {
    test('Subtotal < 100k -> Diskon 0%', () {
      final controller = FoodController();
      controller.makanan = nasiGoreng;
      controller.txtJumlah.text = '3'; // 75.000
      controller.hitung();

      expect(controller.subtotal.value, 75000);
      expect(controller.ppn.value, 3750);
      expect(controller.diskonPersen.value, 0);
      expect(controller.diskon.value, 0);
      expect(controller.totalBayar.value, 78750);
    });

    test('Subtotal 100k - 200k -> Diskon 5%', () {
      final controller = FoodController();
      controller.makanan = nasiGoreng;
      controller.txtJumlah.text = '4'; // 100.000
      controller.hitung();

      expect(controller.subtotal.value, 100000);
      expect(controller.ppn.value, 5000);
      expect(controller.diskonPersen.value, 5);
      expect(controller.diskon.value, 5000);
      expect(controller.totalBayar.value, 100000);
    });

    test('Subtotal > 200k - < 500k (termasuk 425k/450k/475k) -> Diskon 10%', () {
      final controller = FoodController();
      controller.makanan = nasiGoreng;
      controller.txtJumlah.text = '18'; // 450.000
      controller.hitung();

      expect(controller.subtotal.value, 450000);
      expect(controller.ppn.value, 22500);
      expect(controller.diskonPersen.value, 10);
      expect(controller.diskon.value, 45000);
      expect(controller.totalBayar.value, 427500);
    });

    test('Subtotal 500k - 1jt -> Diskon 20%', () {
      final controller = FoodController();
      controller.makanan = nasiGoreng;
      controller.txtJumlah.text = '20'; // 500.000
      controller.hitung();

      expect(controller.subtotal.value, 500000);
      expect(controller.ppn.value, 25000);
      expect(controller.diskonPersen.value, 20);
      expect(controller.diskon.value, 100000);
      expect(controller.totalBayar.value, 425000);
    });

    test('Subtotal > 1jt -> Diskon 30%', () {
      final controller = FoodController();
      controller.makanan = nasiGoreng;
      controller.txtJumlah.text = '41'; // 1.025.000
      controller.hitung();

      expect(controller.subtotal.value, 1025000);
      expect(controller.ppn.value, 51250);
      expect(controller.diskonPersen.value, 30);
      expect(controller.diskon.value, 307500);
      expect(controller.totalBayar.value, 768750);
    });
  });

  group('CartController Keranjang & Checkout', () {
    test('Tambah ke keranjang, gabung item sama, dan checkout', () {
      final cart = CartController();
      cart.tambahKeKeranjang(nasiGoreng, 4); // 100.000
      cart.tambahKeKeranjang(nasiGoreng, 2); // +50.000 -> 6 porsi = 150.000
      cart.tambahKeKeranjang(ayamBakar, 10); // +300.000 -> total 450.000

      expect(cart.keranjang.length, 2);
      expect(cart.keranjang[0].jumlah, 6);

      cart.checkout();
      expect(cart.subtotal.value, 450000);
      expect(cart.ppn.value, 22500);
      expect(cart.diskonPersen.value, 10);
      expect(cart.diskon.value, 45000);
      expect(cart.totalBayar.value, 427500);
    });
  });
}
