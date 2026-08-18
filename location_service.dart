import '../models/location_model.dart';

/// Provides dummy location data — no real GPS/maps involved.
class LocationService {
  static List<LocationModel> savedPlaces() {
    return [
      LocationModel(
        id: 'loc_home',
        title: 'Home',
        subtitle: 'Sector 62, Noida, UP',
        category: 'home',
        lat: 28.6139,
        lng: 77.2090,
      ),
      LocationModel(
        id: 'loc_work',
        title: 'Work',
        subtitle: 'Cyber Hub, Gurugram, HR',
        category: 'work',
        lat: 28.4949,
        lng: 77.0890,
      ),
    ];
  }

  static List<LocationModel> recentSearches() {
    return [
      LocationModel(
        id: 'loc_r1',
        title: 'Indira Gandhi International Airport',
        subtitle: 'Terminal 3, New Delhi',
        category: 'recent',
        lat: 28.5562,
        lng: 77.1000,
      ),
      LocationModel(
        id: 'loc_r2',
        title: 'Connaught Place',
        subtitle: 'Central Delhi',
        category: 'recent',
        lat: 28.6315,
        lng: 77.2167,
      ),
      LocationModel(
        id: 'loc_r3',
        title: 'DLF Mall of India',
        subtitle: 'Sector 18, Noida',
        category: 'recent',
        lat: 28.5679,
        lng: 77.3260,
      ),
    ];
  }

  static List<LocationModel> popularPlaces() {
    return [
      LocationModel(
        id: 'loc_p1',
        title: 'Select Citywalk',
        subtitle: 'Saket, New Delhi',
        category: 'popular',
        lat: 28.5288,
        lng: 77.2192,
      ),
      LocationModel(
        id: 'loc_p2',
        title: 'India Gate',
        subtitle: 'Rajpath, New Delhi',
        category: 'popular',
        lat: 28.6129,
        lng: 77.2295,
      ),
      LocationModel(
        id: 'loc_p3',
        title: 'Hauz Khas Village',
        subtitle: 'South Delhi',
        category: 'popular',
        lat: 28.5535,
        lng: 77.1892,
      ),
      LocationModel(
        id: 'loc_p4',
        title: 'Botanical Garden Metro',
        subtitle: 'Noida',
        category: 'popular',
        lat: 28.5641,
        lng: 77.3347,
      ),
    ];
  }

  /// Simple local search filter across all dummy locations.
  static List<LocationModel> search(String query) {
    final all = [...savedPlaces(), ...recentSearches(), ...popularPlaces()];
    if (query.trim().isEmpty) return [];
    return all
        .where((loc) =>
    loc.title.toLowerCase().contains(query.toLowerCase()) ||
        loc.subtitle.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  /// Deterministic dummy distance generator based on string hashing,
  /// so the same pickup/destination pair always returns the same distance.
  static double estimateDistanceKm(String pickup, String destination) {
    final seed = (pickup + destination).codeUnits.fold<int>(0, (a, b) => a + b);
    return 3.0 + (seed % 25); // between 3km and 28km
  }
}