// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, use_key_in_widget_constructors, avoid_print

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

// --- SERVICE & PROVIDER STUBS ---
// In a real app, these would all be in separate files.
// We're placing them here to create a single-file prototype.

// As per lib/features/auth/providers/auth_provider.dart
class AuthProvider with ChangeNotifier {
  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  // Mock login check
  Future<void> checkAuthStatus() async {
    await Future.delayed(Duration(seconds: 2));
    // Simulate user is already logged in for this prototype
    _isAuthenticated = true;
    notifyListeners();
  }
}

// As per lib/features/location/providers/location_provider.dart
class LocationProvider with ChangeNotifier {
  String _currentLocation = 'Set Location';
  bool _permissionGranted = false;

  String get currentLocation => _currentLocation;
  bool get permissionGranted => _permissionGranted;

  void grantPermission() {
    _permissionGranted = true;
    _currentLocation = 'Pune, 411007'; // Mock location
    notifyListeners();
  }

  void denyPermission() {
    _permissionGranted = false;
    _currentLocation = 'Set Location';
    notifyListeners();
  }
}

// Other providers from the plan
class CustomerProvider with ChangeNotifier {}
class CategoryProvider with ChangeNotifier {}
class NotificationProvider with ChangeNotifier {}
class StudentProvider with ChangeNotifier {}


// --- MOCK DATA ---
// Mock data to populate the UI, similar to the React prototype.

final mockCategories = [
  {'id': 1, 'name': 'Plumber', 'icon': Icons.plumbing, 'count': 18},
  {'id': 2, 'name': 'Electrician', 'icon': Icons.bolt, 'count': 24},
  {'id': 3, 'name': 'Cleaner', 'icon': Icons.cleaning_services, 'count': 32},
  {'id': 4, 'name': 'Tutor', 'icon': Icons.book, 'count': 12},
  {'id': 5, 'name': 'Painter', 'icon': Icons.format_paint, 'count': 9},
  {'id': 6, 'name': 'Mover', 'icon': Icons.move_to_inbox, 'count': 15},
];

final mockProviders = [
  {'id': 1, 'name': 'Ramesh Kumar', 'skill': 'Plumber', 'rating': 4.8, 'reviews': 120, 'distance': 0.8, 'online': true, 'img': 'https://placehold.co/100x100/E2E8F0/4A5568?text=RK'},
  {'id': 2, 'name': 'Sita Sharma', 'skill': 'Electrician', 'rating': 4.9, 'reviews': 85, 'distance': 1.2, 'online': true, 'img': 'https://placehold.co/100x100/FEE2E2/B91C1C?text=SS'},
  {'id': 3, 'name': 'Arjun Singh', 'skill': 'Tutor (Math)', 'rating': 5.0, 'reviews': 45, 'distance': 2.5, 'online': false, 'img': 'https://placehold.co/100x100/DBEAFE/1E40AF?text=AS'},
  {'id': 4, 'name': 'Priya Patel', 'skill': 'Cleaner', 'rating': 4.7, 'reviews': 210, 'distance': 0.5, 'online': true, 'img': 'https://placehold.co/100x100/D1FAE5/065F46?text=PP'},
];

// New Mock Data for Bookings
final mockBookings = [
  {'id': 1, 'status': 'active', 'provider': mockProviders[1], 'service': 'Fix wiring', 'time': 'Today, 3:00 PM'},
  {'id': 2, 'status': 'scheduled', 'provider': mockProviders[0], 'service': 'Install new sink', 'time': 'Tues, Nov 4 @ 10:00 AM'},
  {'id': 3, 'status': 'completed', 'provider': mockProviders[3], 'service': 'Full Home Cleaning', 'time': 'Oct 28, 2025'},
  {'id': 4, 'status': 'completed', 'provider': mockProviders[2], 'service': 'Math Tutoring', 'time': 'Oct 27, 2025'},
  {'id': 5, 'status': 'scheduled', 'provider': mockProviders[0], 'service': 'Fix leaky faucet', 'time': 'Wed, Nov 5 @ 2:00 PM'},
];


// --- APP ENTRY ---
// As per lib/main.dart

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Set preferred orientation to portrait
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => LocationProvider()),
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => StudentProvider()),
      ],
      child: MaterialApp(
        title: 'KaamConnect',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          fontFamily: 'Inter', // You would add this font in pubspec.yaml assets
          scaffoldBackgroundColor: Color(0xFFF8F9FA),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black87),
            titleTextStyle: TextStyle(
              color: Colors.black87, 
              fontSize: 20, 
              fontWeight: FontWeight.bold
            ),
          ),
          // FIX: Changed TabBarTheme to TabBarThemeData
          tabBarTheme: TabBarThemeData(
            labelColor: Colors.indigo,
            unselectedLabelColor: Colors.grey.shade600,
            indicator: UnderlineTabIndicator(
              borderSide: BorderSide(color: Colors.indigo, width: 3),
              insets: EdgeInsets.symmetric(horizontal: 16.0)
            ),
            labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'Inter'),
            unselectedLabelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: 'Inter'),
          )
        ),
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}

// --- CORE SCREENS (STUBS) ---

// As per lib/features/auth/screens/splash_screen.dart
class SplashScreen extends StatefulWidget {
  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  void _navigate() async {
    // Check auth status
    await context.read<AuthProvider>().checkAuthStatus();

    if (!mounted) return; // Fix for use_build_context_synchronously

    bool isAuthenticated = context.read<AuthProvider>().isAuthenticated;
    bool locationGranted = context.read<LocationProvider>().permissionGranted;

    // Wait for splash animation
    await Future.delayed(Duration(milliseconds: 500)); 

    if (!mounted) return;

    if (isAuthenticated) {
      if (!locationGranted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LocationPermissionScreen()),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => MainAppShell()),
        );
      }
    } else {
      // In a real app, navigate to Onboarding or Login
      // For this prototype, we'll force the location permission flow
       Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LocationPermissionScreen()),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.work, size: 80, color: Colors.indigo),
            SizedBox(height: 20),
            Text(
              'KaamConnect',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

// As per lib/features/location/screens/location_permission_screen.dart
class LocationPermissionScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.location_on, size: 80, color: Colors.indigo),
            ),
            SizedBox(height: 32),
            Text(
              'Enable Your Location',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              'KaamConnect needs your location to find service providers near you.',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 48),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                context.read<LocationProvider>().grantPermission();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => MainAppShell()),
                );
              },
              child: Text('Allow Location', style: TextStyle(fontSize: 16)),
            ),
            SizedBox(height: 12),
            TextButton(
              onPressed: () {
                context.read<LocationProvider>().denyPermission();
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => MainAppShell()),
                );
              },
              child: Text('Maybe Later', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

// Main App Shell with Bottom Navigation
class MainAppShell extends StatefulWidget {
  @override
  MainAppShellState createState() => MainAppShellState();
}

class MainAppShellState extends State<MainAppShell> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    CustomerHomeScreen(),
    BookingsScreen(), // This is the screen we are updating
    InboxScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(51), // Fix for withOpacity
              spreadRadius: 5,
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.work_outline),
                activeIcon: Icon(Icons.work),
                label: 'Bookings',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                activeIcon: Icon(Icons.chat_bubble),
                label: 'Inbox',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
            currentIndex: _selectedIndex,
            selectedItemColor: Colors.indigo,
            unselectedItemColor: Colors.grey.shade600,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            showUnselectedLabels: true,
          ),
        ),
      ),
    );
  }
}


// --- CUSTOMER APP SCREENS ---

// As per lib/features/customer/screens/customer_home_screen.dart
class CustomerHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    String location = context.watch<LocationProvider>().currentLocation;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            // --- Top Bar ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => LocationPickerScreen(),
                      ));
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 5, offset: Offset(0, 2)), // Fix for withOpacity
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.indigo, size: 20),
                          SizedBox(width: 8),
                          Text(
                            location,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 5, offset: Offset(0, 2)), // Fix for withOpacity
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(Icons.notifications_none, color: Colors.grey.shade800),
                          onPressed: () {},
                        ),
                      ),
                      SizedBox(width: 8),
                       Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: Colors.black.withAlpha(13), blurRadius: 5, offset: Offset(0, 2)), // Fix for withOpacity
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(Icons.person_outline, color: Colors.grey.shade800),
                          onPressed: () {
                            // A better way would be to tell MainAppShell to switch tabs
                            print("Navigate to Profile");
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // --- Search Bar ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search for services...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey.shade600),
                  suffixIcon: Icon(Icons.mic, color: Colors.grey.shade600),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                   enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),

            // --- Category Grid ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 16),
            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: mockCategories.length,
                separatorBuilder: (context, index) => SizedBox(width: 12),
                itemBuilder: (context, index) {
                  var cat = mockCategories[index];
                  return CategoryCard(
                    category: cat,
                    onTap: () {
                       Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => CategoryDetailScreen(category: cat),
                      ));
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 24),

            // --- Quick Actions ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  QuickActionButton(
                    text: 'Post Urgent Job',
                    icon: Icons.bolt,
                    color: Colors.red,
                    onTap: () {
                       Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => JobPostingScreen(isUrgent: true),
                      ));
                    },
                  ),
                  SizedBox(width: 12),
                  QuickActionButton(
                    text: 'Schedule Later',
                    icon: Icons.calendar_today,
                    color: Colors.blue,
                     onTap: () {
                       Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => JobPostingScreen(isUrgent: false),
                      ));
                    },
                  ),
                   SizedBox(width: 12),
                  QuickActionButton(
                    text: 'Browse All',
                    icon: Icons.search,
                    color: Colors.green,
                     onTap: () {
                       Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => BrowseProvidersScreen(),
                      ));
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),

            // --- Nearby Providers ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Nearby Providers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () {
                       Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => BrowseProvidersScreen(),
                      ));
                    },
                    child: Text('See All'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: mockProviders.length,
              separatorBuilder: (context, index) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                var provider = mockProviders[index];
                return ProviderCard(
                  provider: provider,
                  onTap: () {
                     Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => ProviderProfileScreen(provider: provider),
                      ));
                  },
                );
              },
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// --- UPDATED BOOKINGS SCREEN ---
class BookingsScreen extends StatefulWidget {
  @override
  BookingsScreenState createState() => BookingsScreenState();
}

class BookingsScreenState extends State<BookingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Map<String, dynamic>> get activeBookings => mockBookings.where((b) => b['status'] == 'active').toList();
  List<Map<String, dynamic>> get scheduledBookings => mockBookings.where((b) => b['status'] == 'scheduled').toList();
  List<Map<String, dynamic>> get completedBookings => mockBookings.where((b) => b['status'] == 'completed').toList();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Bookings'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Active'),
            Tab(text: 'Scheduled'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBookingList(activeBookings),
          _buildBookingList(scheduledBookings),
          _buildBookingList(completedBookings),
        ],
      ),
    );
  }

  Widget _buildBookingList(List<Map<String, dynamic>> bookings) {
    if (bookings.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.work_outline, size: 80, color: Colors.grey.shade400),
            SizedBox(height: 16),
            Text(
              'No bookings here',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.all(16),
      itemCount: bookings.length,
      separatorBuilder: (context, index) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        return BookingCard(booking: bookings[index]);
      },
    );
  }
}

// --- Other Placeholder Screens ---
class InboxScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inbox')),
      body: Center(
        child: ElevatedButton(
          child: Text('View Chat'),
          onPressed: () {
             Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => ChatDetailScreen(chatPartner: mockProviders[0]),
            ));
          },
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Center(
        child: Text('Profile Screen', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

// --- Placeholder Sub-Screens ---
// These are stubs for navigation

class CategoryDetailScreen extends StatelessWidget {
  final Map<String, dynamic> category;
  const CategoryDetailScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category['name'])),
      body: Center(
        child: Text('Details for ${category['name']}', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class ProviderProfileScreen extends StatelessWidget {
  final Map<String, dynamic> provider;
  const ProviderProfileScreen({required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(provider['name'])),
      body: Center(
        child: Text('Profile for ${provider['name']}', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class JobPostingScreen extends StatelessWidget {
  final bool isUrgent;
  const JobPostingScreen({required this.isUrgent});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isUrgent ? 'Post Urgent Job' : 'Schedule Job')),
      body: Center(
        child: Text('Job Posting Form', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class BrowseProvidersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Browse Providers')),
      body: Center(
        child: Text('List of all providers', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class LocationPickerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Set Location')),
      body: Center(
        child: Text('Location Picker Map', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class ChatDetailScreen extends StatelessWidget {
  final Map<String, dynamic> chatPartner;
  const ChatDetailScreen({required this.chatPartner});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(chatPartner['name'])),
      body: Center(
        child: Text('Chat with ${chatPartner['name']}', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

// --- NEW PLACEHOLDER SCREEN ---
class ProviderTrackingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Track Provider')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.map, size: 80, color: Colors.indigo),
            SizedBox(height: 16),
            Text(
              'Live Tracking Map',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'This screen will show the provider\'s live location.',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}


// --- WIDGETS ---
// Reusable widgets from the plan

// As per lib/features/customer/widgets/category_card.dart
class CategoryCard extends StatelessWidget {
  final Map<String, dynamic> category;
  final VoidCallback onTap;

  const CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 100,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.indigo.shade50,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.indigo.shade100, width: 1.5)
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(category['icon'], color: Colors.indigo, size: 30),
            SizedBox(height: 10),
            Text(
              category['name'],
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '${category['count']}+',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

// As per lib/features/customer/widgets/provider_card.dart
class ProviderCard extends StatelessWidget {
  final Map<String, dynamic> provider;
  final VoidCallback onTap;

  const ProviderCard({required this.provider, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
           border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(provider['img']),
                ),
                if (provider['online'])
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      height: 14,
                      width: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    provider['name'],
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    provider['skill'],
                    style: TextStyle(fontSize: 14, color: Colors.indigo),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      SizedBox(width: 4),
                      Text(
                        '${provider['rating']} (${provider['reviews']} reviews)',
                        style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${provider['distance']} km',
                style: TextStyle(
                  color: Colors.blue.shade800,
                  fontWeight: FontWeight.w600,
                  fontSize: 13
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// As per lib/features/customer/widgets/quick_action_button.dart
class QuickActionButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final MaterialColor color; // Fix: Changed Color to MaterialColor
  final VoidCallback onTap;

  const QuickActionButton({
    required this.text,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
          decoration: BoxDecoration(
            color: color.withAlpha(26), // Fix for withOpacity
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withAlpha(77)) // Fix for withOpacity
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              SizedBox(height: 8),
              Text(
                text,
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: color.shade800), // This is now valid
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- NEW BOOKING CARD WIDGET ---
class BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;
  
  const BookingCard({required this.booking});

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return Colors.green;
      case 'scheduled':
        return Colors.blue;
      case 'completed':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
     switch (status) {
      case 'active':
        return Icons.directions_run;
      case 'scheduled':
        return Icons.calendar_today;
      case 'completed':
        return Icons.check_circle;
      default:
        return Icons.help;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = booking['provider'] as Map<String, dynamic>;
    final status = booking['status'] as String;
    final statusColor = _getStatusColor(status);

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  // FIX: Used withAlpha() instead of withOpacity()
                  color: statusColor.withAlpha(26),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(_getStatusIcon(status), color: statusColor, size: 16),
                    SizedBox(width: 6),
                    Text(
                      status.substring(0, 1).toUpperCase() + status.substring(1),
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.more_vert, color: Colors.grey.shade600),
            ],
          ),
          Divider(height: 24),
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(provider['img']),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      provider['name'],
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      provider['skill'],
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            booking['service'],
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.access_time, color: Colors.indigo, size: 18),
              SizedBox(width: 8),
              Text(
                booking['time'],
                style: TextStyle(fontSize: 15, color: Colors.grey.shade800, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          SizedBox(height: 16),
          if (status == 'active')
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(Icons.track_changes),
              label: Text('Track Provider'),
              onPressed: () {
                // FIX: Implemented navigation
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => ProviderTrackingScreen(),
                ));
              },
            ),
          if (status == 'scheduled')
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(0, 45),
                      side: BorderSide(color: Colors.grey.shade400),
                       shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('Cancel', style: TextStyle(color: Colors.grey.shade800)),
                    onPressed: () {},
                  ),
                ),
                SizedBox(width: 12),
                 Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                      minimumSize: Size(0, 45),
                       shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text('Reschedule'),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
           if (status == 'completed')
             ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 45),
                 shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(Icons.star_border),
              label: Text('Rate Provider'),
              onPressed: () {},
            ),
        ],
      ),
    );
  }
}

