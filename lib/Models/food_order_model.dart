class FoodOrderModel {
  final String namaMakanan;
  final double hargaSatuan;
  final int jumlah;
  final double subtotal;
  final double ppn;
  final double totalBayar;
  final String gambar;

  FoodOrderModel({
    required this.namaMakanan,
    required this.hargaSatuan,
    required this.jumlah,
    required this.subtotal,
    required this.ppn,
    required this.totalBayar,
    required this.gambar,
  });
}
