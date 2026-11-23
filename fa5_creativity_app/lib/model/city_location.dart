class CityLocation {
  final int id;
  final String name;
  final String region;
  final String country;
  final double latitude;
  final double longitude;

  CityLocation.fromData({
    required this.id,
    required this.name,
    required this.region,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  factory CityLocation.fromJson(Map<String, dynamic> json) {
    return CityLocation.fromData(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? 'Unknown City',
      region: (json['admin1'] as String?) ?? '',
      country: (json['country'] as String?) ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get subtitle {
    if (region.isNotEmpty && country.isNotEmpty) return '$region, $country';
    if (country.isNotEmpty) return country;
    return region;
  }

  String get fullLabel => subtitle.isEmpty ? name : '$name, $subtitle';
}
