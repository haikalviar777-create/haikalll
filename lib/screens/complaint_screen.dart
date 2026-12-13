import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/complaint_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

class ComplaintScreen extends StatefulWidget {
  final int initialTab;

  const ComplaintScreen({super.key, this.initialTab = 0});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _reporterController;
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();

  String _selectedCategory = 'Infrastruktur Jalan';
  String _selectedPhoto = '';

  static const _categories = [
    'Infrastruktur Jalan',
    'Kebersihan & Lingkungan',
    'Penerangan Umum',
    'Pelayanan Publik',
    'Keamanan & Ketertiban',
  ];

  @override
  void initState() {
    super.initState();
    final user = context.read<AppProvider>().currentUser;
    _reporterController = TextEditingController(text: user?.name ?? '');
  }

  @override
  void dispose() {
    _reporterController.dispose();
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _pickMockPhoto() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final samples = [
          'foto_lokasi_kejadian.jpg',
          'dokumentasi_warga.png',
        ];
        return Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Foto Pendukung',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 10),
              ...samples.map(
                (file) => ListTile(
                  leading: const Icon(
                    Icons.add_a_photo_rounded,
                    color: AppColors.primary,
                  ),
                  title: Text(file),
                  onTap: () {
                    setState(() => _selectedPhoto = file);
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submitComplaint() {
    if (!_formKey.currentState!.validate()) return;
    final created = context.read<AppProvider>().submitComplaint(
          reporterName: _reporterController.text,
          category: _selectedCategory,
          title: _titleController.text,
          description: _descController.text,
          photoName: _selectedPhoto,
          location: _locationController.text,
        );
    _titleController.clear();
    _descController.clear();
    _locationController.clear();
    setState(() => _selectedPhoto = '');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Laporan ${created.ticketNumber} berhasil dikirim. Lihat progres di tab Riwayat.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final complaints = context.watch<AppProvider>().visibleComplaints;

    return DefaultTabController(
      length: 2,
      initialIndex: widget.initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pengaduan Masyarakat'),
          bottom: const TabBar(
            labelColor: AppColors.primary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'Buat Laporan'),
              Tab(text: 'Riwayat Pengaduan'),
            ],
          ),
        ),
        body: ResponsiveMobileFrame(
          showFrameDecoration: false,
          child: TabBarView(
            children: [
              Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextFormField(
                      controller: _reporterController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Pelapor',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Nama pelapor wajib diisi'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Kategori Pengaduan',
                        prefixIcon: Icon(Icons.category_outlined),
                      ),
                      items: _categories
                          .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _selectedCategory = v);
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Judul Laporan',
                        prefixIcon: Icon(Icons.title_rounded),
                      ),
                      validator: (v) => (v == null || v.trim().length < 5)
                          ? 'Judul laporan minimal 5 karakter'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi Masalah',
                        alignLabelWithHint: true,
                      ),
                      validator: (v) => (v == null || v.trim().length < 10)
                          ? 'Deskripsi masalah minimal 10 karakter'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _locationController,
                      decoration: const InputDecoration(
                        labelText: 'Lokasi Kejadian',
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Lokasi kejadian wajib diisi'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _pickMockPhoto,
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: AppTheme.cardDecoration(),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.photo_camera_rounded,
                              color: AppColors.primary,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _selectedPhoto.isEmpty
                                    ? 'Upload Foto Kejadian (Opsional)'
                                    : 'Foto terpilih: $_selectedPhoto',
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            const Icon(Icons.chevron_right_rounded),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _submitComplaint,
                        icon: const Icon(Icons.send_rounded),
                        label: const Text('Kirim Laporan'),
                      ),
                    ),
                  ],
                ),
              ),
              ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: complaints.length,
                itemBuilder: (context, index) {
                  final item = complaints[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(15),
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
                                  fontSize: 13,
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
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${item.category} • ${item.location}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (item.followUpNote.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.accentSoft,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Tindak Lanjut: ${item.followUpNote}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
