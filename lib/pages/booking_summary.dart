import 'package:flutter/material.dart';
import 'booking_confirmation.dart';
import 'edit_booking.dart';

class BookingSummaryPage extends StatefulWidget {
  final String hallName;
  final int capacity;
  final int hallPrice;
  final String date;
  final String timeSlot;
  final List<Map<String, dynamic>> selectedAddOns;

  const BookingSummaryPage({
    super.key,
    required this.hallName,
    required this.capacity,
    required this.hallPrice,
    required this.date,
    required this.timeSlot,
    required this.selectedAddOns,
  });

  @override
  State<BookingSummaryPage> createState() => _BookingSummaryPageState();
}

class _BookingSummaryPageState extends State<BookingSummaryPage> {
  late String hallName;
  late String date;
  late String timeSlot;
  late List<Map<String, dynamic>> selectedAddOns;

  @override
  void initState() {
    super.initState();
    hallName = widget.hallName;
    date = widget.date;
    timeSlot = widget.timeSlot;
    selectedAddOns = List.from(widget.selectedAddOns);
  }

  @override
  Widget build(BuildContext context) {
    double addOnTotal = selectedAddOns.fold(
      0.0,
          (sum, item) => sum + (item["price"] ?? 0),
    );

    double subtotal = widget.hallPrice.toDouble() + addOnTotal;
    double tax = subtotal * 0.06;
    double total = subtotal + tax;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF2F6),

      appBar: AppBar(
        backgroundColor: const Color(0xFFFCE4EC),
        elevation: 1,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF8E7CC3)),
        title: const Text(
          "Booking Summary",
          style: TextStyle(
            color: Color(0xFF8E7CC3),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            _sectionTitle("Selected Event Hall"),
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _detail("Hall Name", hallName),
                  _detail("Capacity", "${widget.capacity} guests"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _sectionTitle("Date & Time"),
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _detail("Date", date),
                  _detail("Time Slot", timeSlot),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _sectionTitle("Add-on Services"),
            _card(
              selectedAddOns.isEmpty
                  ? const Text("No additional services selected.")
                  : Column(
                children: selectedAddOns
                    .map((e) =>
                    _priceRow(e["title"], e["price"].toDouble()))
                    .toList(),
              ),
            ),

            const SizedBox(height: 16),

            _sectionTitle("Price Summary"),
            _card(
              Column(
                children: [
                  _priceRow("Hall Rental", widget.hallPrice.toDouble()),
                  _priceRow("Add-on Services", addOnTotal),
                  _priceRow("Subtotal", subtotal),
                  _priceRow("Service Tax (6%)", tax),
                  const Divider(),
                  _priceRow("Total Amount", total, bold: true),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [


                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final updatedData = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EditBookingPage(
                            hallName: hallName,
                            date: date,
                            timeSlot: timeSlot,
                            addOns: selectedAddOns,
                          ),
                        ),
                      );

                      if (updatedData != null) {
                        setState(() {
                          hallName = updatedData["hallName"];
                          date = updatedData["date"];
                          timeSlot = updatedData["timeSlot"];
                          selectedAddOns = updatedData["addOns"];
                        });
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF8E7CC3)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      "Edit Booking",
                      style: TextStyle(color: Color(0xFF8E7CC3)),
                    ),
                  ),
                ),

                const SizedBox(width: 12),


                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingConfirmationPage(
                            bookingNumber:
                            "BKG-${DateTime.now().millisecondsSinceEpoch}",
                            fullName: "Dina Athirah",
                            email: "dinaathirah@gmail.com",
                            phone: "+60 12-345 6789",
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF8E7CC3),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Confirm Booking"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }



  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _card(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: child,
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _priceRow(String label, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            "RM ${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
