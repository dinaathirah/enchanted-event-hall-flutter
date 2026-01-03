import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import 'add_new_hall.dart';

class ManageHallsPage extends StatefulWidget {
  const ManageHallsPage({super.key});

  @override
  State<ManageHallsPage> createState() => _ManageHallsPageState();
}

class _ManageHallsPageState extends State<ManageHallsPage> {


  static List<Map<String, dynamic>> halls = [
    {
      "name": "The Gem Grand Hall",
      "capacity": 350,
      "price": 3500,
      "image": "assets/halls/the_gem_grand_hall.png",
      "active": true,
    },
    {
      "name": "Crystal Symphony Hall",
      "capacity": 300,
      "price": 4200,
      "image": "assets/halls/crystal_symphony_hall.png",
      "active": true,
    },
    {
      "name": "Royal Garden Ballroom",
      "capacity": 280,
      "price": 3000,
      "image": "assets/halls/royal_garden_ballroom.png",
      "active": true,
    },
    {
      "name": "Dream Forest Majestic Hall",
      "capacity": 250,
      "price": 2700,
      "image": "assets/halls/dream_forest_majestic_hall.png",
      "active": true,
    },
    {
      "name": "Luxe Grand Hall",
      "capacity": 450,
      "price": 4500,
      "image": "assets/halls/luxe_grand_hall.png",
      "active": true,
    },
    {
      "name": "Aurora Majestic Hall",
      "capacity": 220,
      "price": 3200,
      "image": "assets/halls/aurora_majestic_hall.png",
      "active": true,
    },
    {
      "name": "Ocean Crystal Hall",
      "capacity": 260,
      "price": 3300,
      "image": "assets/halls/ocean_crystal_hall.png",
      "active": true,
    },
    {
      "name": "Magica Snowfall Hall",
      "capacity": 320,
      "price": 3800,
      "image": "assets/halls/magica_snowfall_hall.png",
      "active": true,
    },
    {
      "name": "Golden Flora Hall",
      "capacity": 400,
      "price": 4000,
      "image": "assets/halls/golden_flora_hall.png",
      "active": true,
    },
    {
      "name": "Enchanted Grand Hall",
      "capacity": 400,
      "price": 4800,
      "image": "assets/halls/enchanted_grand_hall.png",
      "active": true,
    },
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF2F6),

      // APP BAR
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
          "Manage Halls",
          style: TextStyle(
            color: Color(0xFF6A4E90),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF6A4E90)),
      ),

      // HALL BUTTON
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF8E7CC3),
        icon: const Icon(Icons.add),
        label: const Text("Add New Hall"),
        onPressed: () async {
          final newHall = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddNewHallPage(),
            ),
          );

          if (newHall != null) {
            setState(() {
              halls.add({
                ...newHall,
                "active": true,
              });
            });
          }
        },
      ),

      // HALL LIST
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: halls.length,
        itemBuilder: (context, index) {
          return _hallCard(halls[index]);
        },
      ),
    );
  }

  // HALL CARD
  Widget _hallCard(Map<String, dynamic> hall) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // IMAGE
          Container(
            height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(hall["image"]),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // NAME + ACTIVE SWITCH
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  hall["name"],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              Switch(
                value: hall["active"],
                activeColor: const Color(0xFF8E7CC3),
                onChanged: (val) {
                  setState(() {
                    hall["active"] = val;
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 6),

          // CAPACITY + PRICE
          Row(
            children: [
              const Icon(Icons.people, size: 18),
              const SizedBox(width: 6),
              Text("${hall["capacity"]} people"),
              const SizedBox(width: 20),
              const Icon(Icons.attach_money, size: 18),
              const SizedBox(width: 6),
              Text("RM ${hall["price"]}"),
            ],
          ),
        ],
      ),
    );
  }
}
