// ─── User Model ─────────────────────────────────────────────────
enum UserRole { patient, admin, staff }

class AppUser {
  final String id;
  final String name;
  final String email;
  final String? nic;
  final UserRole role;
  final String? pharmacyId;
  final String? bloodType;
  final List<String> allergies;
  final String? phone;

  const AppUser({
    required this.id, required this.name, required this.email,
    this.nic, required this.role, this.pharmacyId,
    this.bloodType, this.allergies = const [], this.phone,
  });
}

// ─── Pharmacy Model ──────────────────────────────────────────────
enum PackageStatus { trial, active, inactive }

class Pharmacy {
  final String id;
  final String name;
  final String address;
  final double rating;
  final int reviewCount;
  final double lat;
  final double lng;
  final PackageStatus status;
  final String phone;
  final int daysLeft;
  final List<String> specialties;
  final bool isOpen;
  final String hours;
  final String district;
  final int totalRequests;
  final double monthlyRevenue;

  const Pharmacy({
    required this.id, required this.name, required this.address,
    required this.rating, required this.reviewCount,
    required this.lat, required this.lng, required this.status,
    required this.phone, required this.daysLeft,
    this.specialties = const [], required this.isOpen,
    required this.hours, required this.district,
    this.totalRequests = 0, this.monthlyRevenue = 0,
  });

  String get statusLabel => status == PackageStatus.trial
      ? 'Trial' : status == PackageStatus.active ? 'Active' : 'Inactive';
}

// ─── Request Model ───────────────────────────────────────────────
enum RequestStatus { pending, accepted, ready, completed, rejected }

class MedRequest {
  final String id;
  final String patientId;
  final String patientName;
  final String patientNic;
  final String pharmacyId;
  final String pharmacyName;
  final String medicineNote;
  final RequestStatus status;
  final DateTime createdAt;
  final DateTime? readyAt;
  final int? readyInMinutes;
  final double? amount;
  final String? rejectionReason;
  final bool hasRated;
  final double? rating;

  const MedRequest({
    required this.id, required this.patientId, required this.patientName,
    required this.patientNic, required this.pharmacyId,
    required this.pharmacyName, required this.medicineNote,
    required this.status, required this.createdAt,
    this.readyAt, this.readyInMinutes, this.amount,
    this.rejectionReason, this.hasRated = false, this.rating,
  });

  String get statusLabel {
    switch (status) {
      case RequestStatus.pending: return 'Pending';
      case RequestStatus.accepted: return 'Accepted';
      case RequestStatus.ready: return 'Ready';
      case RequestStatus.completed: return 'Collected';
      case RequestStatus.rejected: return 'Rejected';
    }
  }

  MedRequest copyWith({RequestStatus? status, int? readyInMinutes, String? rejectionReason}) {
    return MedRequest(
      id: id, patientId: patientId, patientName: patientName,
      patientNic: patientNic, pharmacyId: pharmacyId,
      pharmacyName: pharmacyName, medicineNote: medicineNote,
      status: status ?? this.status, createdAt: createdAt,
      readyAt: readyAt, readyInMinutes: readyInMinutes ?? this.readyInMinutes,
      amount: amount, rejectionReason: rejectionReason ?? this.rejectionReason,
      hasRated: hasRated, rating: rating,
    );
  }
}

// ─── Staff Member ────────────────────────────────────────────────
class StaffMember {
  final String id;
  final String name;
  final String email;
  final String role;
  final bool isActive;
  final DateTime joinedAt;

  const StaffMember({
    required this.id, required this.name, required this.email,
    required this.role, this.isActive = true, required this.joinedAt,
  });
}

// ─── Notification ────────────────────────────────────────────────
class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final bool isRead;
  final String icon;

  const AppNotification({
    required this.id, required this.title, required this.body,
    required this.time, this.isRead = false, required this.icon,
  });
}
