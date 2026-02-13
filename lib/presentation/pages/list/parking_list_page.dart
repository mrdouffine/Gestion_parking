import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../domain/entities/parking.dart';
import '../../widgets/parking_card.dart';
import '../details/details_page.dart';

class ParkingListPage extends StatefulWidget {
  final List<Parking> parkings;
  
  const ParkingListPage({
    super.key,
    required this.parkings,
  });

  @override
  State<ParkingListPage> createState() => _ParkingListPageState();
}

class _ParkingListPageState extends State<ParkingListPage> {
  String _searchQuery = '';
  String _activeFilter = 'Tous';

  List<Parking> get _filteredParkings {
    List<Parking> list = List.from(widget.parkings);


    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      list = list.where((p) => 
        p.name.toLowerCase().contains(query) || 
        p.address.toLowerCase().contains(query)
      ).toList();
    }


    if (_activeFilter == 'Disponible') {
        list = list.where((p) => p.isOpen).toList();
    } else if (_activeFilter == 'Prix croissant') {
        list.sort((a, b) => a.pricePerHour.compareTo(b.pricePerHour));
    }

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final displayList = _filteredParkings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parkings à proximité', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Rechercher un parking, une zone...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),


          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildFilterChip('Tous'),
                const SizedBox(width: 8),
                _buildFilterChip('Prix croissant'),
                const SizedBox(width: 8),
                _buildFilterChip('Disponible'),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${displayList.length} parkings trouvés',
                style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 8),


          Expanded(
            child: displayList.isEmpty 
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.local_parking_outlined, size: 64, color: Colors.grey[300]),
                      const SizedBox(height: 16),
                      Text('Aucun parking disponible', style: TextStyle(color: Colors.grey[500], fontSize: 16)),
                      const SizedBox(height: 8),
                      Text('Les données seront chargées depuis le serveur', style: TextStyle(color: Colors.grey[400], fontSize: 13)),
                    ],
                  ),
                )
              : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: displayList.length,
                itemBuilder: (context, index) {
                  final parking = displayList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: ParkingCard(
                        parking: parking,
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailsPage(parking: parking))),
                    ),
                  );
                },
              ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _activeFilter == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        if (selected) {
          setState(() => _activeFilter = label);
        }
      },
      selectedColor: AppTheme.primaryColor,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey[300]!),
      ),
      showCheckmark: false,
    );
  }
}
