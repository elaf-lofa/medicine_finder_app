import 'package:flutter/material.dart';
import '../Classes/Pharmacy.dart';

import '../services/firestore_service.dart';
import 'PharmacyDetails.dart';


class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final service = FirestoreService();

  List<Pharmacy> all = [];
  List<Pharmacy> filtered = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await service.getPharmacies();

    setState(() {
      all = data;
      filtered = data;
      loading = false;
    });
  }

  void search(String text) {
    setState(() {
      filtered = all.where((p) {
        return p.medicines.any(
              (m) => m.toLowerCase().contains(text.toLowerCase()),
        );
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Medicine Finder")),

      body: loading
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [

          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              onChanged: search,
              decoration: InputDecoration(
                hintText: "Search medicine",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final p = filtered[index];

                return Card(
                  child: ListTile(
                    title: Text(p.name),
                    subtitle: Text(p.medicines.join(", ")),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailsScreen(pharmacy: p),
                        ),
                      );
                    },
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