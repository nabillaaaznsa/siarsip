class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int ruanganTersedia;

  DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      totalUser: json['total_user'] ?? 0,
      totalRuangan: json['total_ruangan'] ?? 0,
      totalBooking: json['total_booking'] ?? 0,
      ruanganTersedia: json['ruangan_tersedia'] ?? 0,
    );
  }
}