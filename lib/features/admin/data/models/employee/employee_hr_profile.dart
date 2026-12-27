class EmployeeHrProfile {
  const EmployeeHrProfile({
    this.employmentArrangement = fullTime,
    this.medicalInsurance = false,
    this.socialInsurance = false,
    this.idCard = false,
    this.birthCertificate = false,
    this.graduationCertificate = false,
    this.jobOffer = false,
    this.jobRole = false,
    this.companyPolicy = false,
    this.nda = false,
  });

  static const fullTime = 'FULL_TIME';
  static const partTime = 'PART_TIME';
  static const withoutContract = 'WITHOUT_CONTRACT';

  final String employmentArrangement;
  final bool medicalInsurance;
  final bool socialInsurance;
  final bool idCard;
  final bool birthCertificate;
  final bool graduationCertificate;
  final bool jobOffer;
  final bool jobRole;
  final bool companyPolicy;
  final bool nda;

  factory EmployeeHrProfile.fromCustomFields(Map<String, dynamic>? fields) {
    final raw = fields?['hrProfile'];
    final profile = raw is Map
        ? Map<String, dynamic>.from(raw)
        : const <String, dynamic>{};
    final arrangement = profile['employmentArrangement'] as String?;

    return EmployeeHrProfile(
      employmentArrangement: {
            fullTime,
            partTime,
            withoutContract,
          }.contains(arrangement)
          ? arrangement!
          : fullTime,
      medicalInsurance: profile['medicalInsurance'] == true,
      socialInsurance: profile['socialInsurance'] == true,
      idCard: profile['idCard'] == true,
      birthCertificate: profile['birthCertificate'] == true,
      graduationCertificate: profile['graduationCertificate'] == true,
      jobOffer: profile['jobOffer'] == true,
      jobRole: profile['jobRole'] == true,
      companyPolicy: profile['companyPolicy'] == true,
      nda: profile['nda'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    'employmentArrangement': employmentArrangement,
    'medicalInsurance': medicalInsurance,
    'socialInsurance': socialInsurance,
    'idCard': idCard,
    'birthCertificate': birthCertificate,
    'graduationCertificate': graduationCertificate,
    'jobOffer': jobOffer,
    'jobRole': jobRole,
    'companyPolicy': companyPolicy,
    'nda': nda,
  };

  EmployeeHrProfile copyWith({
    String? employmentArrangement,
    bool? medicalInsurance,
    bool? socialInsurance,
    bool? idCard,
    bool? birthCertificate,
    bool? graduationCertificate,
    bool? jobOffer,
    bool? jobRole,
    bool? companyPolicy,
    bool? nda,
  }) => EmployeeHrProfile(
    employmentArrangement:
        employmentArrangement ?? this.employmentArrangement,
    medicalInsurance: medicalInsurance ?? this.medicalInsurance,
    socialInsurance: socialInsurance ?? this.socialInsurance,
    idCard: idCard ?? this.idCard,
    birthCertificate: birthCertificate ?? this.birthCertificate,
    graduationCertificate:
        graduationCertificate ?? this.graduationCertificate,
    jobOffer: jobOffer ?? this.jobOffer,
    jobRole: jobRole ?? this.jobRole,
    companyPolicy: companyPolicy ?? this.companyPolicy,
    nda: nda ?? this.nda,
  );
}
