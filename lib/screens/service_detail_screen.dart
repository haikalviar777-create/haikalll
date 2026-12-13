import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import 'complaint_screen.dart';
import 'letter_form_screen.dart';
import 'tracking_screen.dart';

class ServiceDetailScreen extends StatelessWidget {
  final ServiceMenuModel service;

  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(service.title)),
      body: ResponsiveMobileFrame(
        showFrameDecoration: false,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(service.icon, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Estimasi: ${service.estimatedTime}',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: AppTheme.cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Deskripsi Layanan',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    service.shortDesc,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Dokumen Persyaratan',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.accentSoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      service.requirements,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  if (service.isComplaint) {
                    Navigator.push(
                      context,
                      AppRoutes.smoothRoute(const ComplaintScreen()),
                    );
                  } else {
                    Navigator.push(
                      context,
                      AppRoutes.smoothRoute(
                        LetterFormScreen(initialLetterType: service.title),
                      ),
                    );
                  }
                },
                icon: Icon(
                  service.isComplaint
                      ? Icons.campaign_rounded
                      : Icons.edit_document,
                ),
                label: Text(
                  service.isComplaint
                      ? 'Buat Pengaduan Sekarang'
                      : 'Ajukan ${service.title}',
                ),
              ),
            ),
            if (!service.isComplaint) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      AppRoutes.smoothRoute(const TrackingScreen()),
                    );
                  },
                  icon: const Icon(Icons.track_changes_rounded),
                  label: const Text('Lacak Status Pengajuan'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
