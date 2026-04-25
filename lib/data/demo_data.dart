import '../models/models.dart';

// ══════════════════════════════════════════════════════════════
//  DEMO CREDENTIALS  (shown on login screens too)
//  ─────────────────────────────────────────────────────────
//  Patient  ›  NIC: 199012345678   PIN: 1234
//  Admin    ›  admin@medplus.lk    Password: Admin@123
//  Staff    ›  staff@medplus.lk    Password: Staff@123
// ══════════════════════════════════════════════════════════════

class DemoData {
  // ─── Users ────────────────────────────────────────────────
  static const AppUser patient = AppUser(
    id: 'p001',
    name: 'Amara Perera',
    email: 'amara@gmail.com',
    nic: '199012345678',
    role: UserRole.patient,
    bloodType: 'O+',
    allergies: ['Penicillin', 'Sulfa Drugs'],
    phone: '+94 77 123 4567',
  );

  static const AppUser admin = AppUser(
    id: 'a001',
    name: 'Dr. Roshan Fernando',
    email: 'admin@medplus.lk',
    role: UserRole.admin,
    pharmacyId: 'ph001',
    phone: '+94 11 234 5678',
  );

  static const AppUser staff = AppUser(
    id: 's001',
    name: 'Nimal Jayasinghe',
    email: 'staff@medplus.lk',
    role: UserRole.staff,
    pharmacyId: 'ph001',
    phone: '+94 77 987 6543',
  );

  // ─── Pharmacies ───────────────────────────────────────────
  static const List<Pharmacy> pharmacies = [
    Pharmacy(
      id: 'ph001',
      name: 'MedPlus Pharmacy',
      address: '42 Galle Road, Colombo 03',
      rating: 4.8,
      reviewCount: 214,
      lat: 6.8935,
      lng: 79.8525,
      status: PackageStatus.active,
      phone: '+94 11 234 5678',
      daysLeft: 0,
      specialties: ['General', 'Diabetes', 'Cardiology', 'Pediatric'],
      isOpen: true,
      hours: '7:00 AM – 10:00 PM',
      district: 'Colombo 03',
      totalRequests: 1240,
      monthlyRevenue: 185000,
    ),
    Pharmacy(
      id: 'ph002',
      name: 'Apollo Health Pharmacy',
      address: '18 Ward Place, Colombo 07',
      rating: 4.7,
      reviewCount: 189,
      lat: 6.9014,
      lng: 79.8617,
      status: PackageStatus.active,
      phone: '+94 11 345 6789',
      daysLeft: 0,
      specialties: ['General', 'Oncology', 'Dermatology'],
      isOpen: true,
      hours: '8:00 AM – 9:00 PM',
      district: 'Colombo 07',
      totalRequests: 980,
      monthlyRevenue: 142000,
    ),
    Pharmacy(
      id: 'ph003',
      name: 'CareWell Drugs',
      address: '77 High Level Rd, Nugegoda',
      rating: 4.2,
      reviewCount: 97,
      lat: 6.8703,
      lng: 79.8876,
      status: PackageStatus.trial,
      phone: '+94 11 456 7890',
      daysLeft: 18,
      specialties: ['General', 'Ayurveda'],
      isOpen: true,
      hours: '8:30 AM – 8:30 PM',
      district: 'Nugegoda',
      totalRequests: 234,
      monthlyRevenue: 48000,
    ),
    Pharmacy(
      id: 'ph004',
      name: 'LifeLine Pharmacy',
      address: '5 Duplication Rd, Colombo 05',
      rating: 4.5,
      reviewCount: 152,
      lat: 6.8786,
      lng: 79.8742,
      status: PackageStatus.active,
      phone: '+94 11 567 8901',
      daysLeft: 0,
      specialties: ['General', 'Nutrition', 'Homeopathy'],
      isOpen: false,
      hours: '9:00 AM – 7:00 PM',
      district: 'Colombo 05',
      totalRequests: 760,
      monthlyRevenue: 112000,
    ),
    Pharmacy(
      id: 'ph005',
      name: 'Sunrise Pharmacy',
      address: '33 Borella Road, Colombo 08',
      rating: 3.9,
      reviewCount: 64,
      lat: 6.9147,
      lng: 79.8628,
      status: PackageStatus.trial,
      phone: '+94 11 678 9012',
      daysLeft: 7,
      specialties: ['General'],
      isOpen: true,
      hours: '7:30 AM – 9:30 PM',
      district: 'Colombo 08',
      totalRequests: 89,
      monthlyRevenue: 21000,
    ),
  ];

  // ─── Patient Requests ─────────────────────────────────────
  static List<MedRequest> requests = [
    MedRequest(
      id: 'r001',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Amoxicillin 500mg × 10 tabs\nParacetamol 500mg × 20 tabs\nOmeprazole 20mg × 14 caps',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    MedRequest(
      id: 'r002',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph002',
      pharmacyName: 'Apollo Health Pharmacy',
      medicineNote: 'Insulin Glargine 100 U/mL (1 vial)\nAlcohol Swabs × 50',
      status: RequestStatus.ready,
      createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 15)),
      readyInMinutes: 0,
      amount: 4850.00,
    ),
    MedRequest(
      id: 'r003',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Metformin 500mg × 60 tabs\nAtorvastatin 10mg × 30 tabs',
      status: RequestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(minutes: 35)),
      readyInMinutes: 20,
    ),
    MedRequest(
      id: 'r004',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph004',
      pharmacyName: 'LifeLine Pharmacy',
      medicineNote: 'Cetirizine 10mg × 14 tabs\nNasal Spray (Fluticasone)',
      status: RequestStatus.completed,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      amount: 1250.00,
      hasRated: true,
      rating: 4.5,
    ),
    MedRequest(
      id: 'r005',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph003',
      pharmacyName: 'CareWell Drugs',
      medicineNote: 'Diclofenac 50mg × 10 tabs',
      status: RequestStatus.rejected,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      rejectionReason: 'Medicine currently out of stock. Please try another pharmacy.',
    ),
  ];

  // ─── All incoming requests for MedPlus (staff view) ───────
  static List<MedRequest> allPharmacyRequests = [
    MedRequest(
      id: 'pr001',
      patientId: 'p002',
      patientName: 'Kamal Silva',
      patientNic: '198XXXXXXX56',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Lisinopril 10mg × 30\nAmlodipine 5mg × 30\nAspirin 75mg × 30',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
    ),
    MedRequest(
      id: 'pr002',
      patientId: 'p003',
      patientName: 'Priya Rathnayake',
      patientNic: '199XXXXXXX12',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Salbutamol Inhaler (200 doses)\nFlucticasone 125mcg Inhaler',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(minutes: 22)),
    ),
    MedRequest(
      id: 'r001',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Amoxicillin 500mg × 10 tabs\nParacetamol 500mg × 20 tabs\nOmeprazole 20mg × 14 caps',
      status: RequestStatus.pending,
      createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    MedRequest(
      id: 'pr003',
      patientId: 'p004',
      patientName: 'Suresh Bandara',
      patientNic: '198XXXXXXX90',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Metformin 1000mg × 60 tabs',
      status: RequestStatus.accepted,
      createdAt: DateTime.now().subtract(const Duration(minutes: 45)),
      readyInMinutes: 10,
    ),
    MedRequest(
      id: 'pr004',
      patientId: 'p005',
      patientName: 'Dilani Wijesinghe',
      patientNic: '200XXXXXXX34',
      pharmacyId: 'ph001',
      pharmacyName: 'MedPlus Pharmacy',
      medicineNote: 'Amoxiclav 625mg × 14 tabs\nIbuprofen 400mg × 10 tabs',
      status: RequestStatus.ready,
      createdAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 10)),
      readyInMinutes: 0,
      amount: 2100.00,
    ),
  ];

  // ─── Staff Members ────────────────────────────────────────
  static final List<StaffMember> staffMembers = [
    StaffMember(
      id: 's001',
      name: 'Nimal Jayasinghe',
      email: 'staff@medplus.lk',
      role: 'Pharmacy Technician',
      isActive: true,
      joinedAt: DateTime(2024, 8, 15),
    ),
    StaffMember(
      id: 's002',
      name: 'Shalini Mendis',
      email: 'shalini@medplus.lk',
      role: 'Dispenser',
      isActive: true,
      joinedAt: DateTime(2025, 1, 10),
    ),
  ];

  // ─── Notifications ────────────────────────────────────────
  static final List<AppNotification> notifications = [
    AppNotification(
      id: 'n1',
      title: 'Medicine Ready 🎉',
      body: 'Your order at Apollo Health is ready for pickup.',
      time: DateTime.now().subtract(const Duration(hours: 1)),
      icon: '✅',
    ),
    AppNotification(
      id: 'n2',
      title: 'Request Accepted',
      body: 'MedPlus accepted your request. Ready in ~20 mins.',
      time: DateTime.now().subtract(const Duration(minutes: 35)),
      icon: '⏱️',
    ),
    AppNotification(
      id: 'n3',
      title: 'Rate Your Experience',
      body: 'How was your visit to LifeLine Pharmacy?',
      time: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true,
      icon: '⭐',
    ),
  ];

  // ─── Login validation ─────────────────────────────────────
  static AppUser? loginPatient(String nic, String pin) {
    if (nic.trim() == '199012345678' && pin == '1234') return patient;
    return null;
  }

  static AppUser? loginPharmacy(String email, String password) {
    if (email.trim() == 'admin@medplus.lk' && password == 'Admin@123') return admin;
    if (email.trim() == 'staff@medplus.lk' && password == 'Staff@123') return staff;
    return null;
  }

  // ─── Helpers ──────────────────────────────────────────────
  static Pharmacy getPharmacyById(String id) =>
      pharmacies.firstWhere((p) => p.id == id);

  static String timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
