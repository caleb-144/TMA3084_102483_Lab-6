import 'package:material_ui/material_ui.dart';
import 'room_list_page.dart';
import 'login_page.dart';

class DashboardPage extends StatefulWidget {
  final String username;

  const DashboardPage({
    super.key,
    this.username = 'Guest',
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DateTime checkIn = DateUtils.dateOnly(DateTime.now());

  DateTime checkOut = DateUtils.dateOnly(DateTime.now())
      .add(const Duration(days: 2));

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> selectDate(bool isCheckIn) async {
    final DateTime? selected = await showDatePicker(
      context: context,
      initialDate: isCheckIn ? checkIn : checkOut,
      firstDate: isCheckIn
          ? DateUtils.dateOnly(DateTime.now())
          : checkIn.add(const Duration(days: 1)),
      lastDate: isCheckIn
          ? DateTime(2035, 12, 30)
          : DateTime(2035, 12, 31),
    );

    if (selected != null && mounted) {
      setState(() {
        if (isCheckIn) {
          checkIn = selected;

          if (!checkOut.isAfter(checkIn)) {
            checkOut = checkIn.add(
              const Duration(days: 1),
            );
          }
        } else {
          checkOut = selected;
        }
      });
    }
  }

  void openRooms() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RoomListPage(),
      ),
    );
  }

  Widget dateCard(
    String title,
    DateTime date,
    bool isCheckIn,
  ) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => selectDate(isCheckIn),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.calendar_month,
                color: Color(0xFFC9A86A),
                size: 30,
              ),

              const SizedBox(height: 8),

              Text(
                title,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                formatDate(date),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget facility(IconData icon, String name) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: const Color(0xFFE8EDF4),
          child: Icon(
            icon,
            color: const Color(0xFF142D4E),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          name,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sarawak Horizon Hotel'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Welcome, ${widget.username}!',
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF142D4E),
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Discover comfort beyond expectations.',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              // HOTEL BANNER FROM LOCAL ASSETS
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/hotel.jpg',
                      height: 210,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 210,
                          color: const Color(0xFF142D4E),
                          child: const Center(
                            child: Icon(
                              Icons.hotel,
                              size: 70,
                              color: Colors.white,
                            ),
                          ),
                        );
                      },
                    ),

                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        color: Colors.black54,
                        child: const Text(
                          'Experience Luxury in Sarawak',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Sarawak Horizon Hotel & Resort',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Row(
                children: [
                  Icon(
                    Icons.location_on,
                    color: Color(0xFFC9A86A),
                    size: 20,
                  ),

                  Expanded(
                    child: Text(
                      'Kuching, Sarawak, Malaysia',
                    ),
                  ),

                  Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),

                  Text(' 4.8'),
                ],
              ),

              const SizedBox(height: 18),

              const Text(
                'About Our Hotel',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Enjoy a relaxing stay in the heart of Kuching. '
                'Our hotel offers elegant rooms, exceptional dining, '
                'a swimming pool and modern facilities for every guest.',
                style: TextStyle(
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Hotel Facilities',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceAround,
                children: [
                  facility(Icons.wifi, 'Wi-Fi'),
                  facility(Icons.restaurant, 'Dining'),
                  facility(Icons.pool, 'Pool'),
                  facility(Icons.local_parking, 'Parking'),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Plan Your Stay',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              // DATE PICKERS
              Row(
                children: [
                  dateCard(
                    'Check-in',
                    checkIn,
                    true,
                  ),

                  const SizedBox(width: 12),

                  dateCard(
                    'Check-out',
                    checkOut,
                    false,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: openRooms,
                icon: const Icon(Icons.bed),
                label: const Text(
                  'Explore Available Rooms',
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF142D4E),
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 1) {
            openRooms();
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bed_outlined),
            label: 'Rooms',
          ),
        ],
      ),
    );
  }
}