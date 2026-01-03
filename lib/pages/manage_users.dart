import 'package:flutter/material.dart';
import 'admin_dashboard.dart';

class ManageUsersPage extends StatelessWidget {
  const ManageUsersPage({super.key});

  static final List<Map<String, dynamic>> users = [
    {
      "name": "Admin User",
      "email": "admin_enchantedeventhall@gmail.com",
      "role": "Admin",
      "joined": "2024-01-01",
    },
    {
      "name": "Sarah Johnson",
      "email": "sarah.j@gmail.com",
      "role": "User",
      "joined": "2024-10-15",
    },
    {
      "name": "Michael Chen",
      "email": "michael.c@gmail.com",
      "role": "User",
      "joined": "2024-11-20",
    },
    {
      "name": "Emma Davis",
      "email": "emma.d@gmail.com",
      "role": "User",
      "joined": "2024-12-05",
    },
    {
      "name": "James Wilson",
      "email": "james.w@gmail.com",
      "role": "User",
      "joined": "2024-09-12",
    },
    {
      "name": "Dina Athirah",
      "email": "dinaathirah@gmail.com",
      "role": "User",
      "joined": "2026-01-07",
    },
  ];

  @override
  Widget build(BuildContext context) {
    int totalUsers = users.length;
    int totalAdmins =
        users.where((u) => u["role"] == "Admin").length;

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
          "Manage Users",
          style: TextStyle(
            color: Color(0xFF6A4E90),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _searchBar(),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _summaryCard(
                    Icons.person,
                    "Total Users",
                    "$totalUsers",
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _summaryCard(
                    Icons.shield,
                    "Total Admins",
                    "$totalAdmins",
                    Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "All Users",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...users.map((u) => _userCard(u)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _searchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search),
          hintText: "Search by name or email...",
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _summaryCard(
      IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey)),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _userCard(Map<String, dynamic> user) {
    bool isAdmin = user["role"] == "Admin";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
            const Color(0xFF8E7CC3).withOpacity(0.15),
            child: Text(
              user["name"][0],
              style: const TextStyle(
                color: Color(0xFF6A4E90),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      user["name"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: isAdmin
                            ? Colors.purple.withOpacity(0.15)
                            : Colors.blue.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        user["role"],
                        style: TextStyle(
                          fontSize: 12,
                          color:
                          isAdmin ? Colors.purple : Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  user["email"],
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                "Joined",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              Text(
                user["joined"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
