import 'package:flutter/material.dart';
import 'cancel_booking_page.dart';

class EditBookingPage extends StatefulWidget {
  final String hallName;
  final String date;
  final String timeSlot;
  final List<Map<String, dynamic>> addOns;

  const EditBookingPage({
    super.key,
    required this.hallName,
    required this.date,
    required this.timeSlot,
    required this.addOns,
  });

  @override
  State<EditBookingPage> createState() => _EditBookingPageState();
}

class _EditBookingPageState extends State<EditBookingPage> {
  late String selectedHall;
  late String selectedDate;
  late String selectedTime;
  late List<Map<String, dynamic>> addOnList;

  final List<String> halls = [
    "Golden Flora Hall",
    "Dream Forest Majestic Hall",
    "Royal Garden Ballroom",
    "The Gem Grand Hall",
    "Crystal Symphony Hall",
    "Luxe Grand Hall",
    "Aurora Majestic Hall",
    "Ocean Crystal Hall",
    "Magica Snowfall Hall",
    "Enchanted Grand Hall",
  ];

  final List<String> timeSlots = [
    "9:00 AM – 1:00 PM",
    "2:00 PM – 6:00 PM",
    "7:00 PM – 11:00 PM",
  ];

  @override
  void initState() {
    super.initState();
    selectedHall = widget.hallName;
    selectedDate = widget.date;

    // 🔴 IMPORTANT: force match
    selectedTime = timeSlots.contains(widget.timeSlot)
        ? widget.timeSlot
        : timeSlots.first;

    addOnList = widget.addOns.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF2F6),

      appBar: AppBar(
        title: const Text("Edit Booking"),
        backgroundColor: const Color(0xFFFCE4EC),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            _section("Event Hall"),
            _box(
              DropdownButton<String>(
                value: selectedHall,
                isExpanded: true,
                underline: const SizedBox(),
                items: halls
                    .map((h) => DropdownMenuItem(value: h, child: Text(h)))
                    .toList(),
                onChanged: (val) => setState(() => selectedHall = val!),
              ),
            ),

            _section("Date"),
            _box(
              GestureDetector(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2030),
                  );

                  if (picked != null) {
                    setState(() {
                      selectedDate =
                      "${picked.day}-${picked.month}-${picked.year}";
                    });
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(selectedDate),
                    const Icon(Icons.calendar_today),
                  ],
                ),
              ),
            ),

            _section("Time Slot"),
            _box(
              DropdownButton<String>(
                value: selectedTime,
                isExpanded: true,
                underline: const SizedBox(),
                items: timeSlots
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (val) => setState(() => selectedTime = val!),
              ),
            ),

            _section("Add-on Services"),
            _box(
              Column(
                children: addOnList.map((item) {
                  return CheckboxListTile(
                    value: item["selected"] ?? false,
                    title: Text(item["title"]),
                    onChanged: (val) {
                      setState(() => item["selected"] = val);
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // SAVE & RETURN DATA
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "hallName": selectedHall,
                  "date": selectedDate,
                  "timeSlot": selectedTime,
                  "addOns": addOnList,
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8E7CC3),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text("Save Changes"),
            ),

            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CancelBookingPage(
                      bookingNumber: "BKG-2024-001234",
                      customerName: "Dina Athirah",
                      hallName: selectedHall,
                      date: selectedDate,
                      timeSlot: selectedTime,
                    ),
                  ),
                );
              },
              child: const Text("Cancel Booking"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String t) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 6),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
    ),
  );

  Widget _box(Widget c) => Container(
    padding: const EdgeInsets.all(14),
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.grey.shade300),
    ),
    child: c,
  );
}
