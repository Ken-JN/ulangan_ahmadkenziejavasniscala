import 'package:ulangan_ahmadkenziejavasniscala/Models/makanan_model.dart';
import 'package:get/get.dart';

class HomepageController extends GetxController {
  RxList<MakananModel> listMakanan = <MakananModel>[
    MakananModel(
      namaMakanan: 'Nasi Goreng Spesial',
      deskripsiMakanan:
          'Nasi goreng telur mata sapi, dan kerupuk.',
      harga: 25000,
      gambar:
          'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=600&q=80',
    ),
    MakananModel(
      namaMakanan: 'Ayam Bakar Madu',
      deskripsiMakanan:
          'Ayam bakar olesan madu',
      harga: 30000,
      gambar:
          'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?auto=format&fit=crop&w=600&q=80',
    ),
    MakananModel(
      namaMakanan: 'Sate Ayam Madura',
      deskripsiMakanan:
          '10 tusuk sate ayam',
      harga: 28000,
      gambar:
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
    ),
    MakananModel(
      namaMakanan: 'Mie Ayam Bakso',
      deskripsiMakanan:
          'Mie dengan topping ayam kecap',
      harga: 20000,
      gambar:
          'https://images.unsplash.com/photo-1612927601601-6638404737ce?auto=format&fit=crop&w=600&q=80',
    ),
    MakananModel(
      namaMakanan: 'Es Teh Manis Jumbo',
      deskripsiMakanan:
          'Minuman teh segar',
      harga: 8000,
      gambar:
          'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=600&q=80',
    ),
  ].obs;
}
