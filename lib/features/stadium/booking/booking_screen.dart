import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookingScreen extends StatefulWidget {
  final dynamic stadium;

  const BookingScreen({super.key, required this.stadium});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {

  String selectedDate = "";
  String selectedTime = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("حجز الملعب"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("اختر التاريخ"),
            SizedBox(height: 10),

            TextField(
              onChanged: (value) {
                selectedDate = value;
              },
              decoration: InputDecoration(
                hintText: "مثال: 2026-02-20",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            Text("اختر الوقت"),
            SizedBox(height: 10),

            TextField(
              onChanged: (value) {
                selectedTime = value;
              },
              decoration: InputDecoration(
                hintText: "مثال: 8 مساءً",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            //  ده زر تأكيد الحجز
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {

                  final user = FirebaseAuth.instance.currentUser;

                  if (selectedDate.isEmpty || selectedTime.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("من فضلك اختر التاريخ والوقت")),
                    );
                    return;
                  }

                  await FirebaseFirestore.instance.collection('bookings').add({
                    'stadiumName': widget.stadium.name,
                    'date': selectedDate,
                    'time': selectedTime,
                    'userId': user!.uid,
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("تم الحجز بنجاح ✅")),
                  );

                  Navigator.pop(context);
                },
                child: Text("تأكيد الحجز"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
