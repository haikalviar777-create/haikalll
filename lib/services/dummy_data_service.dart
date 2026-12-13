import 'package:flutter/material.dart';
import '../models/banner_model.dart';
import '../models/complaint_model.dart';
import '../models/letter_request_model.dart';
import '../models/news_model.dart';
import '../models/service_model.dart';
import '../models/user_model.dart';
import '../models/village_info_model.dart';

/// Layanan data dummy yang terstruktur agar mudah diganti dengan
/// integrasi Firebase Firestore atau REST API di masa mendatang.
class DummyDataService {
  DummyDataService._();

  static String maskNik(String nik) {
    final clean = nik.replaceAll(RegExp(r'\D'), '');
    if (clean.length < 8) return '••••-••••';
    return '${clean.substring(0, 4)}••••••••${clean.substring(clean.length - 4)}';
  }

  static List<UserModel> initialUsers() => [
        const UserModel(
          id: 'usr-warga-1',
          name: 'Budi Santoso',
          email: 'warga@desadigital.id',
          nikMasked: '0000••••••••0001',
          phone: '0812-0000-0101',
          address: 'Dusun Krajan RT 02 / RW 01',
          role: UserRole.warga,
        ),
        const UserModel(
          id: 'usr-warga-2',
          name: 'Siti Aminah',
          email: 'siti.aminah@desadigital.id',
          nikMasked: '0000••••••••0002',
          phone: '0812-0000-0102',
          address: 'Dusun Mekar RT 04 / RW 02',
          role: UserRole.warga,
        ),
        const UserModel(
          id: 'usr-admin-1',
          name: 'Ahmad Fauzi (Sekdes)',
          email: 'admin@desadigital.id',
          nikMasked: '0000••••••••9001',
          phone: '0811-0000-0999',
          address: 'Kantor Desa Sukamaju',
          role: UserRole.admin,
        ),
      ];

  static List<BannerModel> initialBanners() => [
        const BannerModel(
          id: 'bnr-1',
          category: 'Program Desa',
          title: 'Program Desa Digital & Layanan Satu Pintu',
          subtitle:
              'Urus surat keterangan kini lebih cepat, transparan, dan dapat dipantau dari rumah.',
          startColor: Color(0xFF1B7F4B),
          endColor: Color(0xFF104D2D),
          icon: Icons.account_balance_rounded,
        ),
        const BannerModel(
          id: 'bnr-2',
          category: 'Promo UMKM Desa',
          title: 'Bazar UMKM & Produk Olahan Pangan Lokal',
          subtitle:
              'Diskon 20% produk keripik singkong, madu hutan, dan batik tulis khas desa setiap akhir pekan.',
          startColor: Color(0xFF218B54),
          endColor: Color(0xFF18663D),
          icon: Icons.storefront_rounded,
        ),
        const BannerModel(
          id: 'bnr-3',
          category: 'Bantuan Sosial',
          title: 'Pengumuman Penyaluran Bantuan Pangan & BLT',
          subtitle:
              'Cek jadwal pengambilan bantuan di Balai Desa sesuai jadwal masing-masing dusun.',
          startColor: Color(0xFF147A61),
          endColor: Color(0xFF0E5443),
          icon: Icons.volunteer_activism_rounded,
        ),
        const BannerModel(
          id: 'bnr-4',
          category: 'Agenda Kegiatan',
          title: 'Kerja Bakti & Penghijauan Lingkungan Minggu Ini',
          subtitle:
              'Mari hadir pukul 07.00 WIB di Lapangan Desa untuk penanaman 200 bibit pohon produktif.',
          startColor: Color(0xFF2E7D32),
          endColor: Color(0xFF1B5E20),
          icon: Icons.park_rounded,
        ),
        const BannerModel(
          id: 'bnr-5',
          category: 'Pelayanan Masyarakat',
          title: 'Layanan Keliling Adminduk di Tiap Posyandu',
          subtitle:
              'Perekaman dan konsultasi dokumen kependudukan hadir setiap hari Rabu pukul 09.00-12.00 WIB.',
          startColor: Color(0xFF1D6F42),
          endColor: Color(0xFF12462A),
          icon: Icons.support_agent_rounded,
        ),
      ];

  static List<ServiceMenuModel> services() => const [
        ServiceMenuModel(
          id: 'srv-domisili',
          title: 'Surat Domisili',
          shortDesc: 'Keterangan tempat tinggal resmi warga di wilayah desa.',
          requirements: 'Foto KTP / KK contoh & surat pengantar RT/RW.',
          estimatedTime: '1 Hari Kerja',
          icon: Icons.home_work_rounded,
        ),
        ServiceMenuModel(
          id: 'srv-sku',
          title: 'Surat Keterangan Usaha',
          shortDesc: 'Dokumen legalitas usaha mikro/kecil warga untuk perbankan atau izin.',
          requirements: 'Identitas pemohon & foto lokasi/jenis usaha.',
          estimatedTime: '1-2 Hari Kerja',
          icon: Icons.store_rounded,
        ),
        ServiceMenuModel(
          id: 'srv-ktp',
          title: 'Surat Pengantar KTP',
          shortDesc: 'Pengantar pembuatan baru, perpanjangan, atau penggantian KTP.',
          requirements: 'Kartu Keluarga & pengantar RT setempat.',
          estimatedTime: '1 Hari Kerja',
          icon: Icons.badge_rounded,
        ),
        ServiceMenuModel(
          id: 'srv-sktm',
          title: 'Surat Keterangan Tidak Mampu',
          shortDesc: 'Untuk keperluan beasiswa pendidikan, layanan kesehatan, atau bantuan.',
          requirements: 'Kartu Keluarga & surat pernyataan dari RT/RW.',
          estimatedTime: '1 Hari Kerja',
          icon: Icons.assignment_ind_rounded,
        ),
        ServiceMenuModel(
          id: 'srv-skck',
          title: 'Surat Pengantar SKCK',
          shortDesc: 'Pengantar resmi desa untuk pengurusan SKCK di kepolisian.',
          requirements: 'KTP, Kartu Keluarga, dan tujuan pengurusan.',
          estimatedTime: '1 Hari Kerja',
          icon: Icons.verified_user_rounded,
        ),
        ServiceMenuModel(
          id: 'srv-pengaduan',
          title: 'Pengaduan Masyarakat',
          shortDesc: 'Laporkan kerusakan fasilitas, layanan publik, atau aspirasi warga.',
          requirements: 'Deskripsi kejadian, lokasi, dan foto pendukung (opsional).',
          estimatedTime: 'Respon Maks. 24 Jam',
          icon: Icons.campaign_rounded,
          isComplaint: true,
        ),
      ];

  static List<LetterRequestModel> initialLetters() => [
        LetterRequestModel(
          id: 'ltr-1',
          trackingNumber: 'SRT-2026-1001',
          userId: 'usr-warga-1',
          fullName: 'Budi Santoso',
          nikMasked: '0000••••••••0001',
          address: 'Dusun Krajan RT 02 / RW 01',
          letterType: 'Surat Domisili',
          purpose: 'Persyaratan administrasi pendaftaran sekolah anak',
          documentName: 'berkas_pengantar_rt_contoh.pdf',
          documentVerified: true,
          status: LetterStatus.selesai,
          adminNote: 'Surat telah ditandatangani dan siap diambil di loket desa.',
          createdAt: DateTime(2026, 12, 1, 9, 30),
        ),
        LetterRequestModel(
          id: 'ltr-2',
          trackingNumber: 'SRT-2026-1002',
          userId: 'usr-warga-1',
          fullName: 'Budi Santoso',
          nikMasked: '0000••••••••0001',
          address: 'Dusun Krajan RT 02 / RW 01',
          letterType: 'Surat Keterangan Usaha',
          purpose: 'Pengajuan modal UMKM warung sembako',
          documentName: 'foto_usaha_warung.jpg',
          documentVerified: true,
          status: LetterStatus.sedangDiproses,
          adminNote: 'Sedang dalam proses verifikasi oleh Kepala Seksi Pelayanan.',
          createdAt: DateTime(2026, 12, 8, 14, 15),
        ),
        LetterRequestModel(
          id: 'ltr-3',
          trackingNumber: 'SRT-2026-1003',
          userId: 'usr-warga-2',
          fullName: 'Siti Aminah',
          nikMasked: '0000••••••••0002',
          address: 'Dusun Mekar RT 04 / RW 02',
          letterType: 'Surat Keterangan Tidak Mampu',
          purpose: 'Pengajuan beasiswa kuliah anak',
          documentName: 'dokumen_kk_contoh.pdf',
          documentVerified: false,
          status: LetterStatus.menungguVerifikasi,
          adminNote: 'Menunggu pemeriksaan kelengkapan berkas oleh petugas.',
          createdAt: DateTime(2026, 12, 10, 10, 0),
        ),
      ];

  static List<ComplaintModel> initialComplaints() => [
        ComplaintModel(
          id: 'cmp-1',
          ticketNumber: 'ADU-2026-0201',
          userId: 'usr-warga-1',
          reporterName: 'Budi Santoso',
          category: 'Infrastruktur Jalan',
          title: 'Lampu Penerangan Jalan Dusun Krajan Padam',
          description:
              'Tiga titik lampu PJU di pertigaan Dusun Krajan padam sejak 2 hari lalu sehingga jalan gelap saat malam.',
          photoName: 'lampu_jalan_padam.jpg',
          location: 'Pertigaan Dusun Krajan RT 02',
          status: ComplaintStatus.ditindaklanjuti,
          followUpNote: 'Tim teknisi desa sudah dijadwalkan melakukan pengecekan hari ini.',
          createdAt: DateTime(2026, 12, 7, 19, 45),
        ),
        ComplaintModel(
          id: 'cmp-2',
          ticketNumber: 'ADU-2026-0202',
          userId: 'usr-warga-2',
          reporterName: 'Siti Aminah',
          category: 'Kebersihan & Lingkungan',
          title: 'Saluran Drainase Tersumbat Sampah Daun',
          description:
              'Saluran air di depan Posyandu Melati tersumbat saat hujan deras, mohon dibersihkan bersama.',
          photoName: 'drainase_tersumbat.jpg',
          location: 'Jl. Melati, Dusun Mekar',
          status: ComplaintStatus.selesai,
          followUpNote: 'Saluran telah dibersihkan oleh tim kebersihan dan warga RT 04.',
          createdAt: DateTime(2026, 12, 3, 8, 20),
        ),
      ];

  static List<NewsModel> initialNews() => [
        const NewsModel(
          id: 'nws-1',
          category: 'Berita Terbaru',
          title: 'Desa Sukamaju Luncurkan Layanan Administrasi Digital Terpadu',
          publishedDate: '10 Desember 2026',
          summary:
              'Warga kini dapat mengajukan surat keterangan dan memantau status pengajuan secara daring.',
          content:
              'Pemerintah Desa Sukamaju resmi menghadirkan aplikasi DESA DIGITAL sebagai wujud transformasi pelayanan publik yang cepat, transparan, dan akuntabel.\n\nMelalui aplikasi ini, masyarakat dapat mengajukan enam layanan utama seperti Surat Domisili, Surat Keterangan Usaha, Pengantar KTP, SKTM, Pengantar SKCK, hingga menyampaikan pengaduan secara langsung.\n\nSetiap pengajuan akan mendapatkan nomor pelacakan unik sehingga warga tidak perlu bolak-balik ke kantor desa hanya untuk menanyakan progres berkas.',
          imageTag: 'digital',
        ),
        const NewsModel(
          id: 'nws-2',
          category: 'Kegiatan Masyarakat',
          title: 'Gotong Royong Bersih Saluran Irigasi Jelang Musim Tanam',
          publishedDate: '08 Desember 2026',
          summary:
              'Ratusan warga bersama kelompok tani membersihkan saluran irigasi sepanjang 2 kilometer.',
          content:
              'Semangat gotong royong kembali terlihat di Desa Sukamaju. Sejak pukul 06.30 WIB, warga dari Dusun Krajan dan Dusun Mekar bahu-membahu membersihkan sedimentasi saluran irigasi.\n\nKegiatan ini bertujuan memperlancar pasokan air ke lahan pertanian warga menjelang musim tanam awal tahun.',
          imageTag: 'kegiatan',
        ),
        const NewsModel(
          id: 'nws-3',
          category: 'Pengumuman Desa',
          title: 'Jadwal Pelayanan Posyandu Balita & Lansia Bulan Desember',
          publishedDate: '05 Desember 2026',
          summary:
              'Pelayanan kesehatan rutin dilaksanakan di 4 balai dusun mulai pukul 08.00 hingga 11.30 WIB.',
          content:
              'Diberitahukan kepada seluruh warga agar membawa buku KIA saat menghadiri Posyandu Balita. Tersedia pula pemeriksaan tekanan darah dan konsultasi gizi gratis bagi warga lanjut usia.',
          imageTag: 'pengumuman',
        ),
        const NewsModel(
          id: 'nws-4',
          category: 'Pembangunan Desa',
          title: 'Pembangunan Jalan Rabat Beton Dusun Mekar Capai 85%',
          publishedDate: '02 Desember 2026',
          summary:
              'Akses jalan tani sepanjang 650 meter ditargetkan rampung akhir bulan untuk mendukung distribusi panen.',
          content:
              'Tim Pelaksana Kegiatan (TPK) Desa melaporkan progres pengerjaan jalan rabat beton Dusun Mekar berjalan lancar sesuai spesifikasi.\n\nPeningkatan kualitas jalan ini diharapkan memangkas biaya angkut hasil pertanian dan mempermudah akses anak sekolah.',
          imageTag: 'pembangunan',
        ),
      ];

  static VillageInfoModel initialVillageInfo() => const VillageInfoModel(
        villageName: 'Desa Sukamaju',
        district: 'Kecamatan Harapan Jaya',
        regency: 'Kabupaten Nusantara',
        province: 'Provinsi Jawa Barat',
        history:
            'Desa Sukamaju berdiri pada tahun 1948 dari penggabungan tiga kampung agraris yang subur di lereng perbukitan. Seiring perkembangan zaman, desa ini bertransformasi menjadi desa mandiri berbasis pertanian modern, UMKM kreatif, dan pelayanan publik digital.',
        vision:
            'Terwujudnya Desa Sukamaju yang Mandiri, Sejahtera, Transparan, dan Berdaya Saing melalui Pelayanan Digital.',
        missions: [
          'Meningkatkan kualitas pelayanan administrasi desa yang cepat, ramah, dan transparan.',
          'Mengembangkan potensi ekonomi lokal melalui pemberdayaan UMKM dan BUMDes.',
          'Membangun infrastruktur desa yang merata, aman, dan ramah lingkungan.',
          'Memperkuat partisipasi masyarakat serta nilai gotong royong dalam pembangunan.',
        ],
        profileSummary:
            'Desa Sukamaju merupakan desa berstatus Mandiri dengan mayoritas mata pencaharian penduduk di sektor pertanian, perdagangan UMKM, dan jasa.',
        potentials: [
          'Pertanian padi organik & hortikultura dataran rendah',
          'Sentra UMKM olahan pangan lokal dan kerajinan bambu',
          'Agrowisata Kebun Edukasi & Taman Desa Hijau',
          'BUMDes Mart sebagai pusat distribusi produk warga',
        ],
        areaSize: '428 Hektar (4 Dusun, 8 RW, 24 RT)',
        boundaries:
            'Utara: Desa Mekarsari • Selatan: Sungai Citarik • Timur: Desa Jayamukti • Barat: Kecamatan Sumber',
        totalPopulation: 5420,
        officeAddress:
            'Jl. Raya Sukamaju No. 01, Kec. Harapan Jaya, Kab. Nusantara 40000 (Data Contoh)',
        whatsapp: '+62 812-0000-1234',
        email: 'pelayanan@desasukamaju.contoh.id',
        serviceHours: 'Senin - Jumat: 08.00 - 15.30 WIB • Sabtu: 08.00 - 12.00 WIB',
        mapCoordinates: '-6.914744, 107.609810 (Titik Contoh Kantor Desa)',
        officials: [
          VillageOfficial(
            name: 'H. Rahmat Hidayat',
            position: 'Kepala Desa',
            period: '2022 - 2028',
          ),
          VillageOfficial(
            name: 'Ahmad Fauzi, S.AP',
            position: 'Sekretaris Desa',
            period: 'Perangkat Tetap',
          ),
          VillageOfficial(
            name: 'Dewi Lestari, S.E',
            position: 'Kaur Keuangan',
            period: 'Perangkat Tetap',
          ),
          VillageOfficial(
            name: 'Rizky Pratama',
            position: 'Kasi Pelayanan & Kesejahteraan',
            period: 'Perangkat Tetap',
          ),
          VillageOfficial(
            name: 'Hendra Wijaya',
            position: 'Kasi Pemerintahan',
            period: 'Perangkat Tetap',
          ),
        ],
      );
}
