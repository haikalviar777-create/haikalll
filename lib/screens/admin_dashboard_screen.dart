import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/complaint_model.dart';
import '../models/letter_request_model.dart';
import '../models/user_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();

    if (!provider.isAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Dashboard Admin')),
        body: ResponsiveMobileFrame(
          showFrameDecoration: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: AppTheme.cardDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.lock_rounded,
                      size: 46,
                      color: AppColors.statusRevision,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Akses Khusus Perangkat Desa',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Silakan masuk menggunakan akun Admin untuk mengelola layanan dan data desa.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Kembali'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Dashboard Admin Desa'),
          bottom: const TabBar(
            isScrollable: true,
            labelColor: AppColors.primary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'Statistik'),
              Tab(text: 'Pengajuan Surat'),
              Tab(text: 'Pengaduan'),
              Tab(text: 'Masyarakat'),
              Tab(text: 'Konten & Info'),
            ],
          ),
        ),
        body: ResponsiveMobileFrame(
          showFrameDecoration: false,
          child: TabBarView(
            children: [
              _AdminStatsTab(provider: provider),
              _AdminLettersTab(provider: provider),
              _AdminComplaintsTab(provider: provider),
              _AdminCitizensTab(provider: provider),
              _AdminContentTab(provider: provider),
            ],
          ),
        ),
      ),
    );
  }
}

class _AdminStatsTab extends StatelessWidget {
  final AppProvider provider;

  const _AdminStatsTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final cards = [
      ('Total Penduduk', '${provider.totalPopulation}', Icons.groups_rounded),
      ('Pengajuan Surat', '${provider.totalLetterRequests}', Icons.description_rounded),
      ('Pengaduan Masuk', '${provider.totalComplaints}', Icons.campaign_rounded),
      ('Surat Selesai', '${provider.completedLetters}', Icons.task_alt_rounded),
      ('Berita Aktif', '${provider.news.length}', Icons.newspaper_rounded),
      ('Banner Aktif', '${provider.banners.length}', Icons.view_carousel_rounded),
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cards.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.4,
      ),
      itemBuilder: (context, index) {
        final item = cards[index];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(item.$3, color: AppColors.primary, size: 26),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.$2,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Text(
                    item.$1,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AdminLettersTab extends StatelessWidget {
  final AppProvider provider;

  const _AdminLettersTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.letters.length,
      itemBuilder: (context, index) {
        final item = provider.letters[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.trackingNumber} • ${item.letterType}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                  ),
                  StatusBadge(
                    label: item.status.label,
                    color: item.status.color,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Pemohon: ${item.fullName} (${item.nikMasked})',
                style: const TextStyle(fontSize: 12.5),
              ),
              Text(
                'Berkas: ${item.documentName}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      value: item.documentVerified,
                      activeColor: AppColors.primary,
                      title: const Text(
                        'Dokumen Terverifikasi',
                        style: TextStyle(fontSize: 12.5),
                      ),
                      onChanged: (val) {
                        provider.updateLetterStatus(
                          letterId: item.id,
                          status: item.status,
                          documentVerified: val ?? false,
                        );
                      },
                    ),
                  ),
                ],
              ),
              DropdownButtonFormField<LetterStatus>(
                initialValue: item.status,
                decoration: const InputDecoration(
                  labelText: 'Ubah Status Pengajuan',
                  isDense: true,
                ),
                items: LetterStatus.values
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    )
                    .toList(),
                onChanged: (newStatus) {
                  if (newStatus != null) {
                    provider.updateLetterStatus(
                      letterId: item.id,
                      status: newStatus,
                      adminNote: 'Status diperbarui oleh admin menjadi ${newStatus.label}.',
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AdminComplaintsTab extends StatelessWidget {
  final AppProvider provider;

  const _AdminComplaintsTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.complaints.length,
      itemBuilder: (context, index) {
        final item = provider.complaints[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.ticketNumber,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                  StatusBadge(
                    label: item.status.label,
                    color: item.status.color,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Pelapor: ${item.reporterName} • ${item.location}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<ComplaintStatus>(
                initialValue: item.status,
                decoration: const InputDecoration(
                  labelText: 'Status Tindak Lanjut',
                  isDense: true,
                ),
                items: ComplaintStatus.values
                    .map(
                      (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                    )
                    .toList(),
                onChanged: (newStatus) {
                  if (newStatus != null) {
                    provider.updateComplaintStatus(
                      complaintId: item.id,
                      status: newStatus,
                      followUpNote:
                          'Ditindaklanjuti perangkat desa (${newStatus.label}).',
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AdminCitizensTab extends StatelessWidget {
  final AppProvider provider;

  const _AdminCitizensTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final citizens =
        provider.users.where((u) => u.role == UserRole.warga).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ElevatedButton.icon(
          onPressed: () => _showAddCitizenDialog(context, provider),
          icon: const Icon(Icons.person_add_rounded),
          label: const Text('Tambah Data Masyarakat'),
        ),
        const SizedBox(height: 12),
        ...citizens.map(
          (c) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: AppTheme.cardDecoration(),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: AppColors.accentSoft,
                  child: Icon(Icons.person_rounded, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'NIK: ${c.nikMasked} • ${c.address}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showAddCitizenDialog(BuildContext context, AppProvider provider) {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final nikCtrl = TextEditingController(text: '0000000000000099');
    final phoneCtrl = TextEditingController();
    final addrCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Data Warga'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama Lengkap'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: nikCtrl,
                decoration: const InputDecoration(labelText: 'NIK Contoh (16 Digit)'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'No. HP'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: addrCtrl,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty) return;
              provider.addCitizen(
                name: nameCtrl.text,
                email: emailCtrl.text.isEmpty
                    ? 'warga.baru@desadigital.id'
                    : emailCtrl.text,
                nik: nikCtrl.text,
                phone: phoneCtrl.text,
                address: addrCtrl.text,
              );
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _AdminContentTab extends StatelessWidget {
  final AppProvider provider;

  const _AdminContentTab({required this.provider});

  @override
  Widget build(BuildContext context) {
    final info = provider.villageInfo;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Kelola Informasi Desa',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '${info.villageName} • Penduduk: ${info.totalPopulation}',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: () => _showEditVillageDialog(context, provider),
                icon: const Icon(Icons.edit_rounded, size: 18),
                label: const Text('Ubah Informasi Desa'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Kelola Banner Carousel',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            TextButton.icon(
              onPressed: () => _showAddBannerDialog(context, provider),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Tambah'),
            ),
          ],
        ),
        ...provider.banners.map(
          (b) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: AppTheme.cardDecoration(),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        b.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        b.category,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => provider.deleteBanner(b.id),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.statusRevision,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Kelola Berita Desa',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
            ),
            TextButton.icon(
              onPressed: () => _showAddNewsDialog(context, provider),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Tambah'),
            ),
          ],
        ),
        ...provider.news.map(
          (n) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
            decoration: AppTheme.cardDecoration(),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        '${n.category} • ${n.publishedDate}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => provider.deleteNews(n.id),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.statusRevision,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showEditVillageDialog(BuildContext context, AppProvider provider) {
    final info = provider.villageInfo;
    final nameCtrl = TextEditingController(text: info.villageName);
    final waCtrl = TextEditingController(text: info.whatsapp);
    final hoursCtrl = TextEditingController(text: info.serviceHours);

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Informasi Desa'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Desa'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: waCtrl,
              decoration: const InputDecoration(labelText: 'Nomor WhatsApp'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: hoursCtrl,
              decoration: const InputDecoration(labelText: 'Jam Pelayanan'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              provider.updateVillageInfo(
                villageName: nameCtrl.text,
                whatsapp: waCtrl.text,
                serviceHours: hoursCtrl.text,
              );
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showAddBannerDialog(BuildContext context, AppProvider provider) {
    final catCtrl = TextEditingController(text: 'Pengumuman');
    final titleCtrl = TextEditingController();
    final subCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Banner Carousel'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: catCtrl,
              decoration: const InputDecoration(labelText: 'Kategori'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Judul Banner'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: subCtrl,
              decoration: const InputDecoration(labelText: 'Deskripsi Singkat'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              provider.addBanner(
                category: catCtrl.text,
                title: titleCtrl.text,
                subtitle: subCtrl.text,
              );
              Navigator.pop(context);
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  void _showAddNewsDialog(BuildContext context, AppProvider provider) {
    final catCtrl = TextEditingController(text: 'Berita Terbaru');
    final titleCtrl = TextEditingController();
    final sumCtrl = TextEditingController();
    final contentCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Berita Desa'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: catCtrl,
                decoration: const InputDecoration(labelText: 'Kategori'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: 'Judul Berita'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: sumCtrl,
                decoration: const InputDecoration(labelText: 'Ringkasan'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: contentCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Isi Berita'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.trim().isEmpty) return;
              provider.addNews(
                category: catCtrl.text,
                title: titleCtrl.text,
                summary: sumCtrl.text,
                content: contentCtrl.text.isEmpty
                    ? sumCtrl.text
                    : contentCtrl.text,
              );
              Navigator.pop(context);
            },
            child: const Text('Publikasikan'),
          ),
        ],
      ),
    );
  }
}
