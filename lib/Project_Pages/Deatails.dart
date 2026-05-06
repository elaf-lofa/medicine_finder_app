import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../Classes/Pharmacy.dart';


class DetailsScreen extends StatelessWidget {
  final Pharmacy pharmacy;
  final String selectedMedicine;

  const DetailsScreen({
    super.key,
    required this.pharmacy,
    required this.selectedMedicine,
  });

  // 📞 CALL
  Future<void> callPhone() async {
    final Uri url = Uri.parse("tel:${pharmacy.phone}");
    await launchUrl(url);
  }

  // 📍 MAP
  Future<void> openMap() async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1&query=${pharmacy.lat},${pharmacy.lon}",
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  // 📲 SMS
  Future<void> sendSMS() async {
    final Uri url = Uri.parse(
      "sms:${pharmacy.phone}?body=Do you have $selectedMedicine available?",
    );
    await launchUrl(url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pharmacy.name)),

      body: Column(
        children: [

          // ACTION BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.phone, color: Colors.green),
                    onPressed: callPhone,
                  ),
                  Text("Call"),
                ],
              ),

              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.location_on, color: Colors.red),
                    onPressed: openMap,
                  ),
                  Text("Map"),
                ],
              ),

              Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.sms, color: Colors.blue),
                    onPressed: sendSMS,
                  ),
                  Text("SMS"),
                ],
              ),
            ],
          ),

          // MEDICINES LIST
          Expanded(
            child: ListView.builder(
              itemCount: pharmacy.medicines.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(pharmacy.medicines[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}