import 'package:material_ui/material_ui.dart';

class HotelRoom {
  final String name;
  final String type;
  final double price;
  final String description;
  final String image;
  final List<String> facilities;

  const HotelRoom({
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.image,
    required this.facilities,
  });
}

class RoomListPage extends StatefulWidget {
  const RoomListPage({super.key});

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  double maxPrice = 800;

  String selectedRoomType = 'All';

  bool wifi = false;
  bool breakfast = false;
  bool parking = false;
  bool swimmingPool = false;

  final Set<String> expandedRooms = {};

  final List<HotelRoom> rooms = const [
    HotelRoom(
      name: 'Superior Standard Room',
      type: 'Standard',
      price: 180,
      description:
          'A comfortable room with a queen-sized bed, '
          'air conditioning and a modern private bathroom.',
      image: 'assets/standard.jpg',
      facilities: [
        'Wi-Fi',
        'Parking',
      ],
    ),
    HotelRoom(
      name: 'Deluxe City View',
      type: 'Deluxe',
      price: 320,
      description:
          'A spacious deluxe room featuring a king-sized bed, '
          'beautiful city views and complimentary breakfast.',
      image: 'assets/deluxe.jpg',
      facilities: [
        'Wi-Fi',
        'Breakfast',
        'Parking',
      ],
    ),
    HotelRoom(
      name: 'Presidential Luxury Suite',
      type: 'Suite',
      price: 780,
      description:
          'Our finest accommodation with premium furnishings, '
          'a spacious lounge and exclusive guest amenities.',
      image: 'assets/suite.jpg',
      facilities: [
        'Wi-Fi',
        'Breakfast',
        'Parking',
        'Swimming Pool',
      ],
    ),
  ];

  List<HotelRoom> get filteredRooms {
    return rooms.where((room) {
      final matchesPrice = room.price <= maxPrice;

      final matchesType = selectedRoomType == 'All' ||
          room.type == selectedRoomType;

      final matchesWifi =
          !wifi || room.facilities.contains('Wi-Fi');

      final matchesBreakfast =
          !breakfast || room.facilities.contains('Breakfast');

      final matchesParking =
          !parking || room.facilities.contains('Parking');

      final matchesPool =
          !swimmingPool ||
          room.facilities.contains('Swimming Pool');

      return matchesPrice &&
          matchesType &&
          matchesWifi &&
          matchesBreakfast &&
          matchesParking &&
          matchesPool;
    }).toList();
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF142D4E),
      ),
    );
  }

  Widget filterCard(Widget child) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  void resetFilters() {
    setState(() {
      maxPrice = 800;
      selectedRoomType = 'All';
      wifi = false;
      breakfast = false;
      parking = false;
      swimmingPool = false;
      expandedRooms.clear();
    });
  }

  Widget roomImage(
    String path, {
    required double width,
    required double height,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Center(
              child: Icon(
                Icons.bed,
                size: 40,
                color: Colors.grey,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final availableRooms = filteredRooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Rooms'),
        actions: [
          IconButton(
            tooltip: 'Reset Filters',
            onPressed: resetFilters,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text(
                'Find Your Perfect Stay',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF142D4E),
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Customize your room preferences below.',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 16),

              // SLIDER
              filterCard(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle('Maximum Room Price'),

                    const SizedBox(height: 10),

                    Text(
                      'RM ${maxPrice.toStringAsFixed(0)} / night',
                      style: const TextStyle(
                        color: Color(0xFF142D4E),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Slider(
                      value: maxPrice,
                      min: 100,
                      max: 800,
                      divisions: 14,
                      label: 'RM ${maxPrice.round()}',
                      activeColor: const Color(0xFF142D4E),
                      onChanged: (value) {
                        setState(() {
                          maxPrice = value;
                        });
                      },
                    ),

                    const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text('RM 100'),
                        Text('RM 800'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // RADIO BUTTONS
              filterCard(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle('Room Type'),

                    RadioListTile<String>(
                      title: const Text('All Room Types'),
                      value: 'All',
                      groupValue: selectedRoomType,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          selectedRoomType = value!;
                        });
                      },
                    ),

                    RadioListTile<String>(
                      title: const Text('Standard'),
                      value: 'Standard',
                      groupValue: selectedRoomType,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          selectedRoomType = value!;
                        });
                      },
                    ),

                    RadioListTile<String>(
                      title: const Text('Deluxe'),
                      value: 'Deluxe',
                      groupValue: selectedRoomType,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          selectedRoomType = value!;
                        });
                      },
                    ),

                    RadioListTile<String>(
                      title: const Text('Suite'),
                      value: 'Suite',
                      groupValue: selectedRoomType,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          selectedRoomType = value!;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // CHECKBOXES
              filterCard(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionTitle('Additional Facilities'),

                    CheckboxListTile(
                      title: const Text('Free Wi-Fi'),
                      secondary: const Icon(Icons.wifi),
                      value: wifi,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          wifi = value ?? false;
                        });
                      },
                    ),

                    CheckboxListTile(
                      title: const Text('Breakfast Included'),
                      secondary: const Icon(Icons.restaurant),
                      value: breakfast,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          breakfast = value ?? false;
                        });
                      },
                    ),

                    CheckboxListTile(
                      title: const Text('Free Parking'),
                      secondary: const Icon(Icons.local_parking),
                      value: parking,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          parking = value ?? false;
                        });
                      },
                    ),

                    CheckboxListTile(
                      title: const Text('Swimming Pool'),
                      secondary: const Icon(Icons.pool),
                      value: swimmingPool,
                      dense: true,
                      onChanged: (value) {
                        setState(() {
                          swimmingPool = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              sectionTitle(
                'Matching Rooms (${availableRooms.length})',
              ),

              const SizedBox(height: 12),

              if (availableRooms.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.search_off,
                        size: 50,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'No rooms match your preferences.',
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              else

                // EXPANSION PANELS
                ExpansionPanelList(
                  elevation: 1,
                  expandedHeaderPadding: EdgeInsets.zero,

                  expansionCallback: (index, isExpanded) {
                    setState(() {
                      final name = availableRooms[index].name;

                      if (expandedRooms.contains(name)) {
                        expandedRooms.remove(name);
                      } else {
                        expandedRooms.add(name);
                      }
                    });
                  },

                  children: availableRooms.map((room) {
                    return ExpansionPanel(
                      backgroundColor: Colors.white,
                      canTapOnHeader: true,
                      isExpanded: expandedRooms.contains(room.name),

                      headerBuilder: (context, isExpanded) {
                        return Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              roomImage(
                                room.image,
                                width: 80,
                                height: 75,
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      room.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      room.type,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      'RM ${room.price.toStringAsFixed(0)} / night',
                                      style: const TextStyle(
                                        color: Color(0xFF142D4E),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },

                      body: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            roomImage(
                              room.image,
                              width: double.infinity,
                              height: 180,
                            ),

                            const SizedBox(height: 12),

                            Text(
                              room.description,
                              style: const TextStyle(height: 1.5),
                            ),

                            const SizedBox(height: 14),

                            const Text(
                              'Room Facilities',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children:
                                  room.facilities.map((facility) {
                                return Chip(
                                  avatar: const Icon(
                                    Icons.check_circle,
                                    size: 17,
                                    color: Color(0xFF142D4E),
                                  ),
                                  label: Text(facility),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 15),

                            ElevatedButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${room.name} selected. '
                                      'This is a UI demonstration.',
                                    ),
                                  ),
                                );
                              },
                              child: const Text('Select Room'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}