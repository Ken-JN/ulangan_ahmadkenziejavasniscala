import 'package:flutter/material.dart';
import 'package:ulangan_ahmadkenziejavasniscala/Controller/football_controller.dart';
import 'package:get/get.dart';

class FeatMenu extends StatelessWidget {
  FeatMenu({super.key});

  final controller = Get.put(FootballController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("English Premier League"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(14),
                itemCount: controller.listTeam.length,
                itemBuilder: (context, index) {
                  final team = controller.listTeam[index];

                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      leading: Image.network(
                        team.strBadge,
                        height: 50,
                        width: 50,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.sports_soccer, size: 40);
                        },
                      ),
                      title: Text(
                        team.strTeam,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text("Stadion: ${team.strStadium}"),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
