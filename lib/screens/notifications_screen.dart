import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        "title": "Order Confirmed",
        "desc": "Your order #1001 has been confirmed",
        "time": "2 min ago",
        "icon": Icons.check_circle,
        "color": Colors.green
      },
      {
        "title": "Preparing",
        "desc": "Restaurant started preparing your meal",
        "time": "10 min ago",
        "icon": Icons.restaurant,
        "color": Colors.orange
      },
      {
        "title": "On The Way",
        "desc": "Delivery is on the way 🚚",
        "time": "20 min ago",
        "icon": Icons.delivery_dining,
        "color": Colors.blue
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Notifications"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final n = notifications[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: (n["color"] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    n["icon"] as IconData,
                    color: n["color"] as Color,
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n["title"].toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        n["desc"].toString(),
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                Text(
                  n["time"].toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}