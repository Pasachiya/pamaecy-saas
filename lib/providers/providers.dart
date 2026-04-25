import 'package:flutter/material.dart';
import '../models/models.dart';
import '../data/demo_data.dart';

// ─── Auth Provider ───────────────────────────────────────────────
class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  bool loginPatient(String nic, String pin) {
    final user = DemoData.loginPatient(nic, pin);
    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }
    return false;
  }

  bool loginPharmacy(String email, String password) {
    final user = DemoData.loginPharmacy(email, password);
    if (user != null) {
      _currentUser = user;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}

// ─── Request Provider ────────────────────────────────────────────
class RequestProvider extends ChangeNotifier {
  final List<MedRequest> _patientRequests = List.from(DemoData.requests);
  final List<MedRequest> _pharmacyRequests = List.from(DemoData.allPharmacyRequests);

  List<MedRequest> get patientRequests => List.from(_patientRequests);
  List<MedRequest> get pharmacyRequests => List.from(_pharmacyRequests);

  List<MedRequest> get pendingRequests =>
      _pharmacyRequests.where((r) => r.status == RequestStatus.pending).toList();

  List<MedRequest> get acceptedRequests =>
      _pharmacyRequests.where((r) => r.status == RequestStatus.accepted).toList();

  int get activeCount => _pharmacyRequests
      .where((r) => r.status == RequestStatus.pending || r.status == RequestStatus.accepted)
      .length;

  void submitRequest(String pharmacyId, String pharmacyName, String note) {
    final req = MedRequest(
      id: 'r_new_${DateTime.now().millisecondsSinceEpoch}',
      patientId: 'p001',
      patientName: 'Amara Perera',
      patientNic: '1990XXXXXX78',
      pharmacyId: pharmacyId,
      pharmacyName: pharmacyName,
      medicineNote: note,
      status: RequestStatus.pending,
      createdAt: DateTime.now(),
    );
    _patientRequests.insert(0, req);
    _pharmacyRequests.insert(0, req);
    notifyListeners();
  }

  void acceptRequest(String requestId, int readyInMinutes) {
    _updateRequest(requestId, RequestStatus.accepted, readyInMinutes: readyInMinutes);
  }

  void rejectRequest(String requestId, String reason) {
    _updateRequest(requestId, RequestStatus.rejected, rejectionReason: reason);
  }

  void markReady(String requestId) {
    _updateRequest(requestId, RequestStatus.ready, readyInMinutes: 0);
  }

  void markDispensed(String requestId) {
    _updateRequest(requestId, RequestStatus.completed);
  }

  void _updateRequest(String id, RequestStatus status,
      {int? readyInMinutes, String? rejectionReason}) {
    for (int i = 0; i < _pharmacyRequests.length; i++) {
      if (_pharmacyRequests[i].id == id) {
        _pharmacyRequests[i] = _pharmacyRequests[i].copyWith(
          status: status,
          readyInMinutes: readyInMinutes,
          rejectionReason: rejectionReason,
        );
      }
    }
    for (int i = 0; i < _patientRequests.length; i++) {
      if (_patientRequests[i].id == id) {
        _patientRequests[i] = _patientRequests[i].copyWith(
          status: status,
          readyInMinutes: readyInMinutes,
          rejectionReason: rejectionReason,
        );
      }
    }
    notifyListeners();
  }
}
