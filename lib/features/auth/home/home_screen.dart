import 'package:flutter/material.dart';
import 'package:flutter_application_mal3aby_new/features/stadium/details/stadium_details_screen.dart' show StadiumDetailsScreen;
import 'package:flutter_application_mal3aby_new/myBookingsScreen.dart';
import '../../../models/stadium.dart';
import '../../../core/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mal3aby 🏟️"),
        backgroundColor: AppColors.primary,
        actions: [
         IconButton(
  icon: const Icon(Icons.list_alt),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MyBookingsScreen()),
    );
  },
)

        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: stadiums.length,
        itemBuilder: (context, index) {
          final stadium = stadiums[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StadiumDetailsScreen(stadium: stadium),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    child: Image.asset(
                      'assets/ml3ab.png',  // هنا الصورة
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  ListTile(
                    title: Text(
                      stadium.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(stadium.location),
                    trailing: Text("${stadium.price} ج"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
