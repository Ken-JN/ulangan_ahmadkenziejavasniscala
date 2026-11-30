import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';

class CartItem {
  final MakananModel makanan;
  int jumlah;

  CartItem({
    required this.makanan,
    required this.jumlah,
  });
}
