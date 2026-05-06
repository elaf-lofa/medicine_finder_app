import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Classes/Pharmacy.dart';


class DetailsScreen extends StatelessWidget {
  final Pharmacy pharmacy;

  const DetailsScreen({super.key, required this.pharmacy});

  Future<void> call() async {
    final url = Uri.parse("tel:${pharmacy.phone}");
    await launchUrl(url);
  }

  Future<void> sms() async {
    final url = Uri.parse(
      "sms:${pharmacy.phone}?body=Do you have medicine available?",
    );
    await launchUrl(url);
  }

  Future<void> map() async {
    final url = Uri.parse(
      "https://www.google.com/maps?q=${pharmacy.lat},${pharmacy.lon}",
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(pharmacy.name)),

      body: Column(
        children: [

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(icon: Icon(Icons.phone), onPressed: call),
              IconButton(icon: Icon(Icons.sms), onPressed: sms),
              IconButton(icon: Icon(Icons.location_on), onPressed: map),
            ],
          ),

          Expanded(
            child: ListView(
              children: pharmacy.medicines
                  .map((m) => ListTile(title: Text(m)))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}