import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// --- Demo Data ---
final List<Map<String, dynamic>> demoSalons = [
  {
    "name": "Glow & Go Salon",
    "rating": 5.0,
    "reviews": 409,
    "location": "Gulshan 2, Dhaka",
    "type": "Hair Salon",
    "lat": 23.7916,
    "lng": 90.4152,
    "image": "assets/images/4.jpg",
  },
  {
    "name": "Aura Beauty Bar",
    "rating": 4.9,
    "reviews": 359,
    "location": "Uttara, Dhaka",
    "type": "Beauty Salon",
    "lat": 23.8741,
    "lng": 90.3984,
    "image": "assets/images/5.jpg",
  },
  {
    "name": "Chic Cuts",
    "rating": 4.8,
    "reviews": 322,
    "location": "Mohammadpur, Dhaka",
    "type": "Hair Salon",
    "lat": 23.7644,
    "lng": 90.3581,
    "image": "assets/images/6.jpg",
  },
  {
    "name": "Pearl Spa",
    "rating": 4.7,
    "reviews": 199,
    "location": "Bailey Road, Dhaka",
    "type": "Spa",
    "lat": 23.7416,
    "lng": 90.4106,
    "image": "assets/images/7.jpg",
  },
  // Add more salons if you like
];

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _filteredSalons = demoSalons;
  String _selectedSort = "Sort";
  String _selectedPrice = "Price";
  String _selectedType = "Type";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_applyFilters);
  }

  void _applyFilters() {
    String query = _searchController.text.trim().toLowerCase();
    setState(() {
      _filteredSalons = demoSalons.where((salon) {
        return salon["name"].toString().toLowerCase().contains(query) ||
            salon["location"].toString().toLowerCase().contains(query) ||
            salon["type"].toString().toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSortSelected(String? val) {
    setState(() {
      _selectedSort = val ?? "Sort";
    });
  }

  void _onPriceSelected(String? val) {
    setState(() {
      _selectedPrice = val ?? "Price";
    });
  }

  void _onTypeSelected(String? val) {
    setState(() {
      _selectedType = val ?? "Type";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Search bar over the map
          Stack(
            children: [
              SizedBox(
                height: 260,
                // child: FlutterMap(
                //   options: MapOptions(
                //     initialCenter: LatLng(23.8103, 90.4125), // Dhaka
                //     initialZoom: 11,
                //   ),
                //   children: [
                //     // TileLayer(
                //     //   urlTemplate:
                //     //   'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                //     //   userAgentPackageName: 'com.example.app',
                //     // ),
                //     // MarkerLayer(
                //     //   markers: _filteredSalons.map((salon) {
                //     //     return Marker(
                //     //       width: 70,
                //     //       height: 70,
                //     //       point: LatLng(salon['lat'], salon['lng']),
                //     //       child: Column(
                //     //         children: [
                //     //           Container(
                //     //             padding: const EdgeInsets.all(3),
                //     //             decoration: BoxDecoration(
                //     //               color: Colors.black,
                //     //               borderRadius: BorderRadius.circular(10),
                //     //             ),
                //     //             child: Text(
                //     //               salon["rating"].toString(),
                //     //               style: const TextStyle(
                //     //                 color: Colors.white,
                //     //                 fontWeight: FontWeight.bold,
                //     //                 fontSize: 13,
                //     //               ),
                //     //             ),
                //     //           ),
                //     //           const Icon(
                //     //             Icons.place,
                //     //             color: Colors.red,
                //     //             size: 36,
                //     //           ),
                //     //         ],
                //     //       ),
                //     //     );
                //     //   }).toList(),
                //     // ),
                //   ],
                // ),
              ),
              // Positioned search bar (just like screenshot)
              Positioned(
                top: 30,
                left: 16,
                right: 16,
                child: Material(
                  borderRadius: BorderRadius.circular(28),
                  elevation: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: Colors.black54),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: 'All treatments',
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.map, color: Colors.black54),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Filters bar
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 8.0,
            ),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.tune),
                  label: const Text("Filter"),
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedSort,
                  underline: Container(),
                  icon: const Icon(Icons.arrow_drop_down),
                  items: ["Sort", "Top rated", "Nearby"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: _onSortSelected,
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedPrice,
                  underline: Container(),
                  icon: const Icon(Icons.arrow_drop_down),
                  items: ["Price", "Low to high", "High to low"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: _onPriceSelected,
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedType,
                  underline: Container(),
                  icon: const Icon(Icons.arrow_drop_down),
                  items: ["Type", "Salon", "Spa", "Barber"]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: _onTypeSelected,
                ),
              ],
            ),
          ),
          // Number of venues
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "${_filteredSalons.length} venues nearby",
                style: const TextStyle(fontSize: 15, color: Colors.black54),
              ),
            ),
          ),
          // List of salons (scrollable)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredSalons.length,
              itemBuilder: (context, i) {
                final salon = _filteredSalons[i];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(18),
                        ),
                        child: Image.asset(
                          salon["image"],
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                height: 130,
                                width: double.infinity,
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: Colors.grey,
                                  size: 40,
                                ),
                              ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              salon["name"],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  salon["rating"].toString(),
                                  style: const TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Icon(
                                  Icons.star,
                                  color: Colors.orange,
                                  size: 15,
                                ),
                                Text(
                                  " (${salon["reviews"]})",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              salon["location"],
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
