class VillageOfficial {
  final String name;
  final String position;
  final String period;

  const VillageOfficial({
    required this.name,
    required this.position,
    required this.period,
  });
}

class VillageInfoModel {
  final String villageName;
  final String district;
  final String regency;
  final String province;
  final String history;
  final String vision;
  final List<String> missions;
  final String profileSummary;
  final List<String> potentials;
  final String areaSize;
  final String boundaries;
  final int totalPopulation;
  final String officeAddress;
  final String whatsapp;
  final String email;
  final String serviceHours;
  final String mapCoordinates;
  final List<VillageOfficial> officials;

  const VillageInfoModel({
    required this.villageName,
    required this.district,
    required this.regency,
    required this.province,
    required this.history,
    required this.vision,
    required this.missions,
    required this.profileSummary,
    required this.potentials,
    required this.areaSize,
    required this.boundaries,
    required this.totalPopulation,
    required this.officeAddress,
    required this.whatsapp,
    required this.email,
    required this.serviceHours,
    required this.mapCoordinates,
    required this.officials,
  });

  VillageInfoModel copyWith({
    String? villageName,
    String? vision,
    String? profileSummary,
    int? totalPopulation,
    String? officeAddress,
    String? whatsapp,
    String? email,
    String? serviceHours,
  }) {
    return VillageInfoModel(
      villageName: villageName ?? this.villageName,
      district: district,
      regency: regency,
      province: province,
      history: history,
      vision: vision ?? this.vision,
      missions: missions,
      profileSummary: profileSummary ?? this.profileSummary,
      potentials: potentials,
      areaSize: areaSize,
      boundaries: boundaries,
      totalPopulation: totalPopulation ?? this.totalPopulation,
      officeAddress: officeAddress ?? this.officeAddress,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
      serviceHours: serviceHours ?? this.serviceHours,
      mapCoordinates: mapCoordinates,
      officials: officials,
    );
  }
}
