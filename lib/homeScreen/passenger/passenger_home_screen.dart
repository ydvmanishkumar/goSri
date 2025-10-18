import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'homepage_side_bar.dart';
import 'notification_screen.dart';

// Import your screens (update paths as per your structure)
import 'confirm_address_screen.dart';
import 'favourites_screen.dart';
import 'ride_history_screens.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'available_cars_screen.dart';

class PassengerHomeScreen extends StatefulWidget {
  const PassengerHomeScreen({super.key});

  @override
  State<PassengerHomeScreen> createState() => _PassengerHomeScreenState();
}

class _PassengerHomeScreenState extends State<PassengerHomeScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  // ✅ Check and request location permission
  Future<void> _checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      _showLocationDialog();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always &&
          permission != LocationPermission.whileInUse) {
        _showLocationDialog();
      }
    }
  }

  // ✅ Alert if location is off
  void _showLocationDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Location Required'),
            content: const Text(
              'Please enable location access to use this app.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  // ✅ Handle bottom navigation taps
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Home
        break;

      case 1:
        // Search
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SearchScreen()),
        );
        break;

      case 2:
        // Favorites
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FavoritesScreen()),
        );
        break;

      case 3:
        // History
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const RideHistoryScreens()),
        );
        break;

      case 4:
        // Profile
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        elevation: 0,
        title: const Text('GoSri to your Destination!'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              );
            },
            icon: const Icon(Icons.notifications),
          ),
        ],
      ),
      drawer: const HomePageSideBar(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔍 Search Destination
          TextField(
            readOnly: true,
            onTap: () {
              // Navigate to Search screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SearchScreen()),
              );
            },
            decoration: InputDecoration(
              hintText: 'Search Destination',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 🚗 Book Your Ride Section
          const Text(
            'Book your Ride',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _rideOption(
                Icons.motorcycle,
                'Bike',
                const ConfirmAddressScreen(),
              ),
              _rideOption(
                Icons.directions_car,
                'Car',
                const AvailableCarsScreen(),
              ),
              _rideOption(Icons.location_on, 'Nearby', null),
            ],
          ),
          const SizedBox(height: 20),

          // 🪧 Banner Section
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(child: Text('Promotional Banner')),
          ),

          const SizedBox(height: 20),

          // 🕒 Ride History Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Ride History',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text('See all', style: TextStyle(color: Colors.blue)),
            ],
          ),
          const SizedBox(height: 10),
          _rideHistoryCard(
            '10 June, 2025',
            'Srinagar, Uttarakhand',
            'Dehradun, Uttarakhand',
            '₹300',
          ),
          _rideHistoryCard('15 June, 2025', 'Delhi', 'Gurgaon', '₹500'),
        ],
      ),

      // 🧭 Bottom Navigation Bar (Now includes SEARCH)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.black54,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  // 🚘 Ride Option Widget
  Widget _rideOption(IconData icon, String label, Widget? page) {
    return GestureDetector(
      onTap: () {
        if (page != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        }
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(icon, color: Colors.amber, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }

  // 📜 Ride History Card Widget
  Widget _rideHistoryCard(
    String date,
    String pickup,
    String dropOff,
    String price,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date and Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date, style: const TextStyle(fontWeight: FontWeight.w500)),
                Text(
                  price,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Pickup
            Row(
              children: const [
                Icon(Icons.location_on, color: Colors.red, size: 16),
                SizedBox(width: 8),
                Text('Pickup'),
              ],
            ),
            Text(pickup),
            const SizedBox(height: 8),

            // Drop Off
            Row(
              children: const [
                Icon(Icons.location_on_outlined, color: Colors.green, size: 16),
                SizedBox(width: 8),
                Text('Drop off'),
              ],
            ),
            Text(dropOff),
          ],
        ),
      ),
    );
  }
}
