import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:medifind/models/Pharmacies.dart';
import 'package:medifind/presentation/pages/Screen/navigation_bar.dart';
import 'package:medifind/providers/pharmacies_provider.dart';
import 'package:provider/provider.dart';

class map extends StatefulWidget {
  final TextEditingController Medcontroller ;
  const map({super.key,required this.Medcontroller});

  @override
  State<map> createState() => _mapState();
}

class _mapState extends State<map> {
  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition();
  }


  late Future<Position> _positionFuture;

  @override
  void initState() {
    super.initState();
    _positionFuture = _determinePosition();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final provider = Provider.of<pharmaciesprovider>(context);
    context.read<pharmaciesprovider>().serchbybrandname(sbname: widget.Medcontroller.text);
    provider.getDatafromAPI();
    List<Pharmacies> pharmaciess = provider.pharmacie;
    String eror = provider.error;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        top: false,
        child: FutureBuilder<Position>(
          future: _positionFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData) {
              return const Center(child: Text('Could not get location'));
            }

            final position = snapshot.data!;
            return Stack(
              children: [
                // Map Container - now takes full available space
                Positioned.fill(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : eror.isNotEmpty
                      ? _buildBaseMap(position)
                      : _buildMapWithPharmacies(position, pharmaciess),
                ),
                Positioned(
                  top: screenHeight * 0.02,
                  left: screenWidth * 0.03,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> NavigationBarExample(
                        )));
                      },
                    ),
                  ),
                ),
                // Search Bar - improved positioning and sizing
                Positioned(
                  top: screenHeight * 0.07,
                  left: screenWidth * 0.05,
                  right: screenWidth * 0.05,
                  child: Material(
                    elevation: 10,
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      height: screenHeight * 0.06,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.white,
                      ),
                      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                      child: Row(
                        children: [
                          Icon(Icons.search, size: screenWidth * 0.06),
                          SizedBox(width: screenWidth * 0.05),
                          Expanded(
                            child: TextField(
                              controller:  widget.Medcontroller,
                              decoration: InputDecoration(
                                hintText: 'Search for medicaments',
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.only(bottom: screenHeight * 0.015),
                              ),
                              style: TextStyle(fontSize: screenWidth * 0.04),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBaseMap(Position position) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(position.latitude, position.longitude),
        initialZoom: 13,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          subdomains: ['a', 'b', 'c'],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(position.latitude, position.longitude),
              child: Icon(
                Icons.location_pin,
                color: Colors.blue,
                size: 40,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMapWithPharmacies(Position position, List<Pharmacies> pharmaciess) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(position.latitude, position.longitude),
        initialZoom: 13,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          subdomains: ['a', 'b', 'c'],
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: LatLng(position.latitude, position.longitude),
              child: const Icon(
                Icons.location_pin,
                color: Colors.blue,
                size: 40,
              ),
            ),
            ...pharmaciess.map((pharmacy) => Marker(
              point: LatLng(pharmacy.coordinates.lat, pharmacy.coordinates.lng),
              child: const Icon(
                Icons.location_pin,
                color: Colors.redAccent,
                size: 40,
              ),
            )),
          ],
        ),
      ],
    );
  }
}