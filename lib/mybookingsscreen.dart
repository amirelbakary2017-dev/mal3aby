// ignore: file_names
import 'package:flutter/material.dart';
import 'package:flutter_application_mal3aby_new/core/colors.dart';
import 'package:flutter_application_mal3aby_new/features/stadium/details/stadium_details_screen.dart';
import 'core/theme.dart';
import 'features/auth/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart';


class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("حجوزاتي 📝"),
        backgroundColor: AppColors.primary,
      ),
      body: myBookings.isEmpty
          ? const Center(child: Text("لم تقم بأي حجز بعد", style: TextStyle(fontSize: 18)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: myBookings.length,
              itemBuilder: (context, index) {
                final booking = myBookings[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.asset(
                          booking.stadiumImage,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      ListTile(
                        title: Text(
                          booking.stadiumName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "الموقع: ${booking.location}\n"
                          "التاريخ: ${booking.date.day}/${booking.date.month}/${booking.date.year}\n"
                          "الوقت: ${booking.time.format(context)}",
                        ),
                        trailing: Text("${booking.price} ج"),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
