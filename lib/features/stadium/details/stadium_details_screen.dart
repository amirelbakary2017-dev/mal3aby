import 'package:flutter/material.dart';
import '../../../models/stadium.dart';
import '../../../core/colors.dart';

// ---- نموذج الحجز ----
class Booking {
  final String stadiumName;
  final String stadiumImage;
  final String location;
  final String price;
  final DateTime date;
  final TimeOfDay time;

  Booking({
    required this.stadiumName,
    required this.stadiumImage,
    required this.location,
    required this.price,
    required this.date,
    required this.time,
  });
}

// ---- قائمة عالمية لحفظ الحجوزات ----
List<Booking> myBookings = [];

class StadiumDetailsScreen extends StatefulWidget {
  final Stadium stadium;

  const StadiumDetailsScreen({super.key, required this.stadium});

  @override
  State<StadiumDetailsScreen> createState() => _StadiumDetailsScreenState();
}

class _StadiumDetailsScreenState extends State<StadiumDetailsScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.stadium.name),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              widget.stadium.image,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Text(
              widget.stadium.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "الموقع: ${widget.stadium.location}",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              "السعر: ${widget.stadium.price} ج",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                DateTime? date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  locale: const Locale("ar"),
                );
                if (date != null) {
                  setState(() {
                    selectedDate = date;
                  });
                }
              },
              child: Text(
                selectedDate == null
                    ? "اختر التاريخ"
                    : "التاريخ: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                TimeOfDay? time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time != null) {
                  setState(() {
                    selectedTime = time;
                  });
                }
              },
              child: Text(
                selectedTime == null
                    ? "اختر الوقت"
                    : "الوقت: ${selectedTime!.format(context)}",
              ),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  if (selectedDate == null || selectedTime == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("من فضلك اختر التاريخ والوقت أولاً"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }

                  // ---- حفظ الحجز في myBookings ----
                  myBookings.add(
                    Booking(
                      stadiumName: widget.stadium.name,
                      stadiumImage: widget.stadium.image, // أو 'assets/ml3ab.png'
                      location: widget.stadium.location,
                      price: widget.stadium.price.toString(),
                      date: selectedDate!,
                      time: selectedTime!,
                    ),
                  );

                  // ---- عرض رسالة نجاح ----
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text("نجاح ✅"),
                        content: Text(
                          "تم الحجز بنجاح بتاريخ "
                          "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year} "
                          "الساعة ${selectedTime!.format(context)}",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop(); // يغلق الـ dialog
                              Navigator.of(context).pop(); // يرجع للـ HomeScreen
                            },
                            child: const Text("حسناً"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text("تأكيد الحجز"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
