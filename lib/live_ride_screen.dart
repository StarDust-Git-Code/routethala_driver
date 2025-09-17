import 'package:flutter/material.dart';

// Assuming you have the reusable header widget from the previous screen
import 'route_selection_screen.dart';

class LiveRideScreen extends StatelessWidget {
  final String selectedRoute;

  const LiveRideScreen({super.key, required this.selectedRoute});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Reusable header
          const HeaderWaveWidget(),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 20.0,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 4.0,
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedRoute,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.grey),
                ],
              ),
            ),
          ),

          // This represents the map area
          const Expanded(
            child: Center(
              child: Text(
                'Map View Placeholder',
                style: TextStyle(color: Colors.grey, fontSize: 22),
              ),
            ),
          ),

          // Bottom Bar for live status and end ride button
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment:
                  CrossAxisAlignment.center, // 👈 THIS LINE IS FIXED
              children: [
                const Text(
                  'Live Location sharing in\nprogress',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Handle "End Ride" logic
                    // This would typically navigate back to the route selection screen
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF47C54),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'End Ride',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
