import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:medicine_finder/Project_Pages/ReuseWedgits.dart';

import '../Classes/Pharmacy.dart';


class MapScreen extends StatelessWidget {
  final List<Pharmacy> pharmacies;

  const MapScreen({super.key, required this.pharmacies});

  @override
  Widget build(BuildContext context) {

    final Set<Marker> markers = pharmacies.map((p) {
      return Marker(
        markerId: MarkerId(p.name),
        position: LatLng(p.lat, p.lon),
        infoWindow: InfoWindow(
          title: p.name,
          snippet: p.medicines.join(", "),
        ),
      );
    }).toSet();

    return Scaffold(
      appBar: CustomWedgits(),

      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(30.0444, 31.2357), // default (Cairo)
          zoom: 12,
        ),
        markers: markers,
      ),
    );
  }
}