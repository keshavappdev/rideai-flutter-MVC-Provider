class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String avatarInitials;
  final double rating;
  final int totalRides;
  final DateTime memberSince;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.avatarInitials,
    required this.rating,
    required this.totalRides,
    required this.memberSince,
  });

  static UserModel dummy() {
    return UserModel(
      id: 'usr_001',
      name: 'Keshav Upadhyay',
      email: 'keshav.upadhyay@example.com',
      phone: '+91 900956 9693',
      avatarInitials: 'KU',
      rating: 4.8,
      totalRides: 47,
      memberSince: DateTime(2023, 3, 14),
    );
  }
}