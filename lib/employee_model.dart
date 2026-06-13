// employee_model.dart
class Employee {
  final String id;
  final String employeeId;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String gender;
  final DateTime dob;
  final String maritalStatus;
  final Address address;
  final JobDetails jobDetails;
  final Documents documents;
  final EmergencyContact emergencyContact;
  final List<Education> education;
  final List<dynamic> experience;
  final List<String> skills;
  final List<dynamic> certifications;
  final String adhaar;
  final String empLink;
  final String qrCodeUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isLoggedIn;
  final DateTime? loginTime;
  final double totalTimeSpent;
  final DateTime? logoutTime;

  Employee({
    required this.id,
    required this.employeeId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.gender,
    required this.dob,
    required this.maritalStatus,
    required this.address,
    required this.jobDetails,
    required this.documents,
    required this.emergencyContact,
    required this.education,
    required this.experience,
    required this.skills,
    required this.certifications,
    required this.adhaar,
    required this.empLink,
    required this.qrCodeUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isLoggedIn,
    this.loginTime,
    required this.totalTimeSpent,
    this.logoutTime,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['_id'] ?? '',
      employeeId: json['employeeId'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      gender: json['gender'] ?? '',
      dob: DateTime.parse(json['dob'] ?? DateTime.now().toString()),
      maritalStatus: json['maritalStatus'] ?? '',
      address: Address.fromJson(json['address'] ?? {}),
      jobDetails: JobDetails.fromJson(json['jobDetails'] ?? {}),
      documents: Documents.fromJson(json['documents'] ?? {}),
      emergencyContact: EmergencyContact.fromJson(json['emergencyContact'] ?? {}),
      education: (json['education'] as List? ?? [])
          .map((e) => Education.fromJson(e ?? {}))
          .toList(),
      experience: json['experience'] ?? [],
      skills: List<String>.from(json['skills'] ?? []),
      certifications: json['certifications'] ?? [],
      adhaar: json['adhaar'] ?? '',
      empLink: json['empLink'] ?? '',
      qrCodeUrl: json['qrCodeUrl'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toString()),
      isLoggedIn: json['isLoggedIn'] ?? false,
      loginTime: json['loginTime'] != null 
          ? DateTime.parse(json['loginTime']) 
          : null,
      totalTimeSpent: (json['totalTimeSpent'] ?? 0).toDouble(),
      logoutTime: json['logoutTime'] != null 
          ? DateTime.parse(json['logoutTime']) 
          : null,
    );
  }
}

class Address {
  final String street;
  final String city;
  final String state;
  final String country;
  final String postalCode;

  Address({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postalCode,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      country: json['country'] ?? '',
      postalCode: json['postalCode'] ?? '',
    );
  }
}

class JobDetails {
  final String employeeId;
  final String department;
  final String designation;
  final DateTime dateOfJoining;
  final String employmentType;

  JobDetails({
    required this.employeeId,
    required this.department,
    required this.designation,
    required this.dateOfJoining,
    required this.employmentType,
  });

  factory JobDetails.fromJson(Map<String, dynamic> json) {
    return JobDetails(
      employeeId: json['employeeId'] ?? '',
      department: json['department'] ?? '',
      designation: json['designation'] ?? '',
      dateOfJoining: DateTime.parse(json['dateOfJoining'] ?? DateTime.now().toString()),
      employmentType: json['employmentType'] ?? '',
    );
  }
}

class Documents {
  final String resumeUrl;
  final String photoUrl;

  Documents({
    required this.resumeUrl,
    required this.photoUrl,
  });

  factory Documents.fromJson(Map<String, dynamic> json) {
    return Documents(
      resumeUrl: json['resumeUrl'] ?? '',
      photoUrl: json['photoUrl'] ?? '',
    );
  }
}

class EmergencyContact {
  final String name;
  final String relation;
  final String phone;
  final String email;

  EmergencyContact({
    required this.name,
    required this.relation,
    required this.phone,
    required this.email,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) {
    return EmergencyContact(
      name: json['name'] ?? '',
      relation: json['relation'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
    );
  }
}

class Education {
  final String degree;
  final String institution;
  final int startYear;
  final int endYear;
  final String grade;
  final String id;

  Education({
    required this.degree,
    required this.institution,
    required this.startYear,
    required this.endYear,
    required this.grade,
    required this.id,
  });

  factory Education.fromJson(Map<String, dynamic> json) {
    return Education(
      degree: json['degree'] ?? '',
      institution: json['institution'] ?? '',
      startYear: json['startYear'] ?? 0,
      endYear: json['endYear'] ?? 0,
      grade: json['grade'] ?? '',
      id: json['_id'] ?? '',
    );
  }
}