import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/letter_request_model.dart';
import '../providers/app_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/responsive_container.dart';
import '../widgets/status_badge.dart';

class TrackingScreen extends StatefulWidget {
  final String? initialQuery;

  const TrackingScreen({super.key, this.initialQuery});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  late final TextEditingController _searchController;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery ?? '';
    _searchController = TextEditingController(text: _query);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final items = _query.trim().isEmpty
        ? provider.visibleLetters
        : provider.visibleLetters
            .where(
              (e) =>
                  e.trackingNumber.toLowerCase().contains(_query.toLowerCase()) ||
                  e.letterType.toLowerCase().contains(_query.toLowerCase()),
            )
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Tracking Pengajuan Surat')),
      body: ResponsiveMobileFrame(
        showFrameDecoration: false,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari nomor pengajuan (contoh: SRT-2026-1001)',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.clear_rounded),
                      )
                    : null,
              ),
              onChanged: (val) => setState(() => _query = val),
            ),
            const SizedBox(height: 16),
            if (items.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: AppTheme.cardDecoration(),
                child: const Column(
                  children: [
                    Icon(
                      Icons.inbox_rounded,
                      size: 42,
                      color: AppColors.textSecondary,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Belum ada pengajuan yang cocok.',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              )
            else
              ...items.map((item) => _TrackingCard(item: item)),
          ],
        ),
      ),
    );
  }
}

class _TrackingCard extends StatelessWidget {
  final LetterRequestModel item;

  const _TrackingCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final stages = [
      'Menunggu Verifikasi',
      item.status == LetterStatus.perluPerbaikan
          ? 'Perlu Perbaikan'
          : 'Sedang Diproses',
      'Disetujui',
      'Selesai',
    ];
    final currentStep = item.status.stepIndex;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.trackingNumber,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
              StatusBadge(label: item.status.label, color: item.status.color),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            item.letterType,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 2),
          Text(
            'Pemohon: ${item.fullName} (${item.nikMasked})',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(stages.length, (i) {
            final isDone = i <= currentStep;
            final isRevision =
                i == 1 && item.status == LetterStatus.perluPerbaikan;
            final dotColor = isRevision
                ? AppColors.statusRevision
                : (isDone ? AppColors.primary : AppColors.border);

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: isDone || isRevision ? dotColor : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: dotColor, width: 2),
                      ),
                      child: isDone || isRevision
                          ? Icon(
                              isRevision
                                  ? Icons.priority_high_rounded
                                  : Icons.check_rounded,
                              size: 11,
                              color: Colors.white,
                            )
                          : null,
                    ),
                    if (i < stages.length - 1)
                      Container(
                        width: 2,
                        height: 20,
                        color: i < currentStep
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                  ],
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Text(
                    stages[i],
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight:
                          i == currentStep ? FontWeight.w700 : FontWeight.w500,
                      color: isRevision
                          ? AppColors.statusRevision
                          : (isDone
                              ? AppColors.textPrimary
                              : AppColors.textSecondary),
                    ),
                  ),
                ),
              ],
            );
          }),
          if (item.adminNote.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.accentSoft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Catatan Petugas: ${item.adminNote}',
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
  }
}
