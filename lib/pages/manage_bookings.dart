import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import 'booking_details_admin.dart';

class ManageBookingsPage extends StatelessWidget {
  const ManageBookingsPage({super.key});

  static final List<Map<String, dynamic>> bookings = [
    {
      "id": "B001",
      "name": "Sarah Johnson",
      "email": "sarah.j@gmail.com",
      "hall": "Ocean Crystal Hall",
      "date": "2025-01-15",
      "time": "9:00",
      "amount": 5000,
      "status": "approved",
    },
    {
      "id": "B002",
      "name": "Michael Chen",
      "email": "michael.c@gmail.com",
      "hall": "Aurora Majestic Hall",
      "date": "2025-01-20",
      "time": "9:00",
      "amount": 3500,
      "status": "pending",
    },
    {
      "id": "B003",
      "name": "Emma Davis",
      "email": "emma.d@gmail.com",
      "hall": "Royal Garden Ballroom",
      "date": "2025-01-25",
      "time": "9:00",
      "amount": 5000,
      "status": "pending",
    },
    {
      "id": "B004",
      "name": "James Wilson",
      "email": "james.w@gmail.com",
      "hall": "Dream Forest Majestic Hall",
      "date": "2025-02-01",
      "time": "9:00",
      "amount": 4200,
      "status": "approved",
    },
    {
      "id": "B005",
      "name": "Dina Athirah",
      "email": "dinaathirah@gmail.com",
      "hall": "Dream Forest Majestic Hall",
      "date": "2025-11-01",
      "time": "9:00",
      "amount": 6572,
      "status": "cancelled",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF2F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFCE4EC),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const AdminDashboardPage(),
              ),
            );
          },
        ),
        title: const Text(
          "Manage Bookings",
          style: TextStyle(
            color: Color(0xFF6A4E90),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6A4E90)),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bookings.length,
        itemBuilder: (context, index) {
          final booking = bookings[index];
          return _bookingCard(context, booking);
        },
      ),
    );
  }

  Widget _bookingCard(BuildContext context, Map<String, dynamic> b) {
    Color statusColor =
    b["status"] == "approved" ? Colors.green :
    b["status"] == "pending" ? Colors.orange : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(b["name"],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  b["status"],
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(b["email"], style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),

          Row(
            children: [
              _info("Booking ID", b["id"]),
              _info("Hall", b["hall"]),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              _info("Event Date", b["date"]),
              _info("Event Time", b["time"]),
            ],
          ),

          const SizedBox(height: 8),
          const Text("Total Amount", style: TextStyle(color: Colors.black54)),
          Text(
            "RM ${b["amount"]}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF8E7CC3),
            ),
          ),

          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8E7CC3),
              ),
              icon: const Icon(Icons.remove_red_eye, size: 18),
              label: const Text("View Details"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        BookingDetailsAdminPage(booking: b),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style:
              const TextStyle(color: Colors.black54, fontSize: 12)),
          Text(value,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}