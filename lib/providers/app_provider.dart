import 'package:flutter/material.dart';
import '../models/banner_model.dart';
import '../models/complaint_model.dart';
import '../models/letter_request_model.dart';
import '../models/news_model.dart';
import '../models/service_model.dart';
import '../models/user_model.dart';
import '../models/village_info_model.dart';
import '../services/dummy_data_service.dart';

class AppProvider extends ChangeNotifier {
  final List<UserModel> _users = DummyDataService.initialUsers();
  UserModel? _currentUser;

  final List<BannerModel> _banners = DummyDataService.initialBanners();
  final List<ServiceMenuModel> _services = DummyDataService.services();
  final List<LetterRequestModel> _letters = DummyDataService.initialLetters();
  final List<ComplaintModel> _complaints = DummyDataService.initialComplaints();
  final List<NewsModel> _news = DummyDataService.initialNews();
  VillageInfoModel _villageInfo = DummyDataService.initialVillageInfo();

  final List<String> _notifications = [
    'Pengajuan SRT-2026-1001 (Surat Domisili) telah Selesai.',
    'Pengajuan SRT-2026-1002 sedang diproses oleh Kasi Pelayanan.',
    'Bazar UMKM Desa dibuka akhir pekan ini di Lapangan Desa.',
  ];

  AppProvider() {
    _currentUser = _users.first; // Default masuk sebagai warga contoh
  }

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.role == UserRole.admin;

  List<UserModel> get users => List.unmodifiable(_users);
  List<BannerModel> get banners => List.unmodifiable(_banners);
  List<ServiceMenuModel> get services => List.unmodifiable(_services);
  List<LetterRequestModel> get letters => List.unmodifiable(_letters);
  List<ComplaintModel> get complaints => List.unmodifiable(_complaints);
  List<NewsModel> get news => List.unmodifiable(_news);
  VillageInfoModel get villageInfo => _villageInfo;
  List<String> get notifications => List.unmodifiable(_notifications);

  int get totalPopulation => _villageInfo.totalPopulation;
  int get totalLetterRequests => _letters.length;
  int get totalComplaints => _complaints.length;
  int get completedLetters =>
      _letters.where((e) => e.status == LetterStatus.selesai).length;

  /// Pengajuan milik pengguna aktif (warga hanya melihat miliknya sendiri; admin melihat semua).
  List<LetterRequestModel> get visibleLetters {
    if (_currentUser == null) return const [];
    if (isAdmin) return letters;
    return _letters.where((e) => e.userId == _currentUser!.id).toList();
  }

  /// Pengaduan milik pengguna aktif (warga melihat miliknya; admin melihat semua).
  List<ComplaintModel> get visibleComplaints {
    if (_currentUser == null) return const [];
    if (isAdmin) return complaints;
    return _complaints.where((e) => e.userId == _currentUser!.id).toList();
  }

  // --- Auth & Profile ---
  String? login({required String email, required String password}) {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      return 'Email dan kata sandi wajib diisi.';
    }
    final normalized = email.trim().toLowerCase();
    final found = _users.where((u) => u.email.toLowerCase() == normalized);
    if (found.isEmpty) {
      return 'Akun tidak ditemukan. Gunakan akun demo warga@desadigital.id atau admin@desadigital.id.';
    }
    _currentUser = found.first;
    notifyListeners();
    return null;
  }

  void loginAsDemo(UserRole role) {
    _currentUser = _users.firstWhere((u) => u.role == role);
    notifyListeners();
  }

  String? register({
    required String name,
    required String email,
    required String nik,
    required String phone,
    required String address,
  }) {
    final normalized = email.trim().toLowerCase();
    if (_users.any((u) => u.email.toLowerCase() == normalized)) {
      return 'Email sudah terdaftar.';
    }
    final newUser = UserModel(
      id: 'usr-warga-${_users.length + 1}',
      name: name.trim(),
      email: normalized,
      nikMasked: DummyDataService.maskNik(nik),
      phone: phone.trim(),
      address: address.trim(),
      role: UserRole.warga,
    );
    _users.add(newUser);
    _currentUser = newUser;
    _notifications.insert(0, 'Selamat datang di DESA DIGITAL, ${newUser.name}.');
    notifyListeners();
    return null;
  }

  void updateProfile({
    required String name,
    required String phone,
    required String address,
  }) {
    if (_currentUser == null) return;
    final updated = _currentUser!.copyWith(
      name: name.trim(),
      phone: phone.trim(),
      address: address.trim(),
    );
    final idx = _users.indexWhere((u) => u.id == updated.id);
    if (idx != -1) {
      _users[idx] = updated;
    }
    _currentUser = updated;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  // --- Pengajuan Surat ---
  LetterRequestModel submitLetter({
    required String fullName,
    required String nik,
    required String address,
    required String letterType,
    required String purpose,
    required String documentName,
  }) {
    final numCode = 1001 + _letters.length;
    final tracking = 'SRT-2026-$numCode';
    final item = LetterRequestModel(
      id: 'ltr-${DateTime.now().millisecondsSinceEpoch}',
      trackingNumber: tracking,
      userId: _currentUser?.id ?? 'guest',
      fullName: fullName.trim(),
      nikMasked: DummyDataService.maskNik(nik),
      address: address.trim(),
      letterType: letterType,
      purpose: purpose.trim(),
      documentName: documentName.trim().isEmpty
          ? 'dokumen_persyaratan.pdf'
          : documentName.trim(),
      status: LetterStatus.menungguVerifikasi,
      adminNote: 'Pengajuan diterima sistem dan menunggu verifikasi petugas.',
      createdAt: DateTime.now(),
    );
    _letters.insert(0, item);
    _notifications.insert(
      0,
      'Pengajuan $letterType ($tracking) berhasil dikirim.',
    );
    notifyListeners();
    return item;
  }

  LetterRequestModel? findLetterByTracking(String query) {
    final q = query.trim().toUpperCase();
    if (q.isEmpty) return null;
    for (final item in _letters) {
      if (item.trackingNumber.toUpperCase() == q) {
        return item;
      }
    }
    return null;
  }

  // --- Pengaduan Masyarakat ---
  ComplaintModel submitComplaint({
    required String reporterName,
    required String category,
    required String title,
    required String description,
    required String photoName,
    required String location,
  }) {
    final numCode = 201 + _complaints.length;
    final ticket = 'ADU-2026-0$numCode';
    final item = ComplaintModel(
      id: 'cmp-${DateTime.now().millisecondsSinceEpoch}',
      ticketNumber: ticket,
      userId: _currentUser?.id ?? 'guest',
      reporterName: reporterName.trim(),
      category: category,
      title: title.trim(),
      description: description.trim(),
      photoName: photoName.trim().isEmpty ? 'tanpa_foto.jpg' : photoName.trim(),
      location: location.trim(),
      status: ComplaintStatus.diterima,
      followUpNote: 'Laporan diterima dan akan diteruskan ke bidang terkait.',
      createdAt: DateTime.now(),
    );
    _complaints.insert(0, item);
    _notifications.insert(
      0,
      'Pengaduan $ticket berhasil dikirim.',
    );
    notifyListeners();
    return item;
  }

  // --- Admin Operations (terproteksi isAdmin) ---
  void updateLetterStatus({
    required String letterId,
    required LetterStatus status,
    bool? documentVerified,
    String? adminNote,
  }) {
    if (!isAdmin) return;
    final idx = _letters.indexWhere((e) => e.id == letterId);
    if (idx == -1) return;
    final current = _letters[idx];
    _letters[idx] = current.copyWith(
      status: status,
      documentVerified: documentVerified ?? current.documentVerified,
      adminNote: adminNote ?? current.adminNote,
    );
    _notifications.insert(
      0,
      'Status ${current.trackingNumber} diperbarui ke ${status.label}.',
    );
    notifyListeners();
  }

  void updateComplaintStatus({
    required String complaintId,
    required ComplaintStatus status,
    required String followUpNote,
  }) {
    if (!isAdmin) return;
    final idx = _complaints.indexWhere((e) => e.id == complaintId);
    if (idx == -1) return;
    final current = _complaints[idx];
    _complaints[idx] = current.copyWith(
      status: status,
      followUpNote: followUpNote,
    );
    _notifications.insert(
      0,
      'Pengaduan ${current.ticketNumber} statusnya menjadi ${status.label}.',
    );
    notifyListeners();
  }

  void addNews({
    required String category,
    required String title,
    required String summary,
    required String content,
  }) {
    if (!isAdmin) return;
    _news.insert(
      0,
      NewsModel(
        id: 'nws-${DateTime.now().millisecondsSinceEpoch}',
        category: category,
        title: title.trim(),
        publishedDate: '11 Desember 2026',
        summary: summary.trim(),
        content: content.trim(),
        imageTag: 'digital',
      ),
    );
    notifyListeners();
  }

  void deleteNews(String id) {
    if (!isAdmin) return;
    _news.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void addBanner({
    required String category,
    required String title,
    required String subtitle,
  }) {
    if (!isAdmin) return;
    _banners.insert(
      0,
      BannerModel(
        id: 'bnr-${DateTime.now().millisecondsSinceEpoch}',
        category: category.trim(),
        title: title.trim(),
        subtitle: subtitle.trim(),
        startColor: const Color(0xFF1B7F4B),
        endColor: const Color(0xFF125A35),
        icon: Icons.campaign_rounded,
      ),
    );
    notifyListeners();
  }

  void deleteBanner(String id) {
    if (!isAdmin) return;
    if (_banners.length <= 1) return;
    _banners.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void updateVillageInfo({
    String? villageName,
    String? vision,
    int? totalPopulation,
    String? officeAddress,
    String? whatsapp,
    String? email,
    String? serviceHours,
  }) {
    if (!isAdmin) return;
    _villageInfo = _villageInfo.copyWith(
      villageName: villageName,
      vision: vision,
      totalPopulation: totalPopulation,
      officeAddress: officeAddress,
      whatsapp: whatsapp,
      email: email,
      serviceHours: serviceHours,
    );
    notifyListeners();
  }

  void addCitizen({
    required String name,
    required String email,
    required String nik,
    required String phone,
    required String address,
  }) {
    if (!isAdmin) return;
    _users.add(
      UserModel(
        id: 'usr-warga-${DateTime.now().millisecondsSinceEpoch}',
        name: name.trim(),
        email: email.trim().toLowerCase(),
        nikMasked: DummyDataService.maskNik(nik),
        phone: phone.trim(),
        address: address.trim(),
        role: UserRole.warga,
      ),
    );
    _villageInfo = _villageInfo.copyWith(
      totalPopulation: _villageInfo.totalPopulation + 1,
    );
    notifyListeners();
  }
}
