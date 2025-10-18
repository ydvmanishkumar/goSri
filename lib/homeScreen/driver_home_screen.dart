import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  late GoogleMapController mapController;
  bool isOnline = false;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final LatLng _center = const LatLng(37.7749, -122.4194);

  final Set<Marker> _markers = {
    const Marker(
      markerId: MarkerId('bike1'),
      position: LatLng(37.7750, -122.4183),
    ),
    const Marker(
      markerId: MarkerId('bike2'),
      position: LatLng(37.7740, -122.4170),
    ),
  };

  int _selectedIndex = 0;

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void _onBottomNavTapped(int index) {
    if (_selectedIndex == index) return;

    setState(() => _selectedIndex = index);

    switch (index) {
      case 1:
        Navigator.pushNamed(context, '/ride_request');
        break;
      case 2:
        Navigator.pushNamed(context, '/earnings');
        break;
      case 3:
        Navigator.pushNamed(context, '/ride_history');
        break;
      case 4:
        _scaffoldKey.currentState?.openDrawer(); // Open drawer on Profile tap
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const DriverMenuDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "Driver Mode",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          Row(
            children: [
              Text(
                isOnline ? "Online" : "Offline",
                style: const TextStyle(color: Colors.black),
              ),
              Switch(
                value: isOnline,
                onChanged: (value) {
                  setState(() => isOnline = value);
                },
                activeColor: Colors.green,
              ),
              const Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(Icons.notifications, color: Colors.black),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(target: _center, zoom: 14.0),
            markers: _markers,
          ),
          if (isOnline) _buildRideRequestCard(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.black,
        onTap: _onBottomNavTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }

  Widget _buildRideRequestCard() {
    return Positioned(
      bottom: 80,
      left: 12,
      right: 12,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.directions_bike),
                  SizedBox(width: 8),
                  Text("Bike"),
                  Spacer(),
                  Text("9 KM"),
                ],
              ),
              const SizedBox(height: 8),
              const Text("Pickup: Marina Beach, Chennai"),
              const SizedBox(height: 4),
              const Text("Drop: T. Nagar, Chennai"),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: () {}, child: const Text("Close")),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                    ),
                    onPressed: () {},
                    child: const Text("Accept"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DriverMenuDrawer extends StatelessWidget {
  const DriverMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: back arrow and notification
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {}, // Add notification logic here
                  ),
                ],
              ),
            ),

            // Profile Section
            Center(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage('images/profile.png'),
                      ),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.videocam,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Manish Kumar',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Scrollable options
            Expanded(
              child: ListView(
                children: [
                  ExpansionTile(
                    leading: const Icon(Icons.person),
                    title: const Text("Driver Profile"),
                    children: [
                      ListTile(
                        title: const Text("Edit Profile Details"),
                        onTap:
                            () => Navigator.pushNamed(context, '/edit_Profile'),
                      ),
                      ListTile(
                        title: const Text("Update Vehicle Info"),
                        onTap:
                            () =>
                                Navigator.pushNamed(context, '/update_vehicle'),
                      ),
                      ListTile(title: const Text("View Ratings"), onTap: () {}),
                    ],
                  ),
                  ExpansionTile(
                    leading: const Icon(Icons.help_outline),
                    title: const Text("Help & Support"),
                    children: [
                      ListTile(
                        title: const Text("Contact Support"),
                        onTap:
                            () => Navigator.pushNamed(
                              context,
                              '/contact-support',
                            ),
                      ),
                      ListTile(
                        title: const Text("FAQs "),
                        onTap: () => Navigator.pushNamed(context, '/faq'),
                      ),
                      ListTile(
                        title: const Text("Policies"),
                        onTap: () => Navigator.pushNamed(context, '/policies'),
                      ),
                    ],
                  ),
                  ExpansionTile(
                    leading: const Icon(Icons.settings),
                    title: const Text("Settings"),
                    children: [
                      ListTile(
                        title: const Text("Change Password"),
                        onTap:
                            () => Navigator.pushNamed(
                              context,
                              '/change_password',
                            ),
                      ),
                      ListTile(
                        title: const Text("Enable/Disable Notifications"),
                        onTap: () {},
                      ),
                      ListTile(
                        title: const Text("Language Preferences"),
                        onTap:
                            () => Navigator.pushNamed(
                              context,
                              '/language_preferences',
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Logout
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ListTile(
                leading: const Icon(Icons.logout),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pushNamed(context, '/mainScreen');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
