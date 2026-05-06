class Pharmacy {
  final String name;
  final List medicines;
 final double lat;
 final double lon;
  final String phone;

  Pharmacy({
    required this.name,
    required this.medicines,
   required this.lat,
   required this.lon,
    required this.phone,
  });

  factory Pharmacy.fromMap(Map<String, dynamic> data) {
    return Pharmacy(
      name: data['Name'] ?? '',
      medicines: List.from(data['medicines'] ?? []),
      phone: data['phone']?.toString() ?? '',
      lat: (data['latitude'] ?? 0).toDouble(),
      lon: (data['logitude'] ?? 0).toDouble(),


    );
  }
  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "medicines": medicines,
      "phone": phone,
      "lat": lat,
      "lon": lon,
    };
  }
}