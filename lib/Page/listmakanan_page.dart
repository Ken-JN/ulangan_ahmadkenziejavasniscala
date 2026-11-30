import 'package:flutter/material.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Controller/listmakanan_controller.dart';
import 'package:ulangan_ahmadkenziejavasniscala/routes.dart';
import 'package:get/get.dart';

class ListMakananPage extends StatelessWidget {
  ListMakananPage({super.key});

  final controller = Get.put(ListmakananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Makanan")),
      body: Container(
        margin: const EdgeInsets.all(18),
        child: Obx(
          () => ListView.builder(
            itemCount: controller.listMakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.listMakanan[index];

              return Dismissible(
                key: ValueKey(makanan.namaMakanan),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                child: InkWell(
                  onTap: () {
                    Get.toNamed(Routes.detailmakanan, arguments: makanan);
                  },
                  child: Card(
                    elevation: 10,
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            makanan.gambar,
                            height: 60,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.fastfood, size: 40),
                          ),
                          Text(
                            makanan.namaMakanan,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Harga: Rp ${makanan.harga.toStringAsFixed(0)}",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
