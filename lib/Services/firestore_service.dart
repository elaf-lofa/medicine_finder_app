import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Classes/Pharmacy.dart';


class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<List<Pharmacy>> getPharmacies() async {
    try {
      // 🌐 ONLINE
      final snapshot = await _db.collection('pharmacies').get();

      final pharmacies = snapshot.docs
          .map((doc) => Pharmacy.fromMap(doc.data()))
          .toList();

      // 💾 SAVE OFFLINE
      final prefs = await SharedPreferences.getInstance();
      final jsonData =
      jsonEncode(pharmacies.map((p) => p.toMap()).toList());

      await prefs.setString("cached_pharmacies", jsonData);

      return pharmacies;

    } catch (e) {
      // 📡 OFFLINE MODE
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString("cached_pharmacies");

      if (cached != null) {
        final List decoded = jsonDecode(cached);
        return decoded.map((e) => Pharmacy.fromMap(e)).toList();
      }

      return [];
    }
  }
}