import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../config/theme.dart';
import '../models/models.dart';
import '../data/demo_data.dart';

// ─── Gradient Button ─────────────────────────────────────────────
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final List<Color> colors;
  final IconData? icon;
  final bool loading;
  final double? width;

  const GradientButton({
    super.key, required this.label, required this.onTap,
    required this.colors, this.icon, this.loading = false, this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: loading ? null : onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(
            color: colors.first.withOpacity(0.4),
            blurRadius: 16, offset: const Offset(0, 6),
          )],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (loading)
              const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
            else ...[
              if (icon != null) ...[Icon(icon, color: Colors.white, size: 18), const SizedBox(width: 8)],
              Text(label, style: AppText.button(Colors.white)),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── Status Badge ────────────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final RequestStatus status;
  const StatusBadge({super.key, required this.status});

  Color get color {
    switch (status) {
      case RequestStatus.pending: return AppColors.statusPending;
      case RequestStatus.accepted: return AppColors.statusAccepted;
      case RequestStatus.ready: return AppColors.statusReady;
      case RequestStatus.completed: return AppColors.statusCompleted;
      case RequestStatus.rejected: return AppColors.statusRejected;
    }
  }

  @override
  Widget build(BuildContext context) {
    final req = MedRequest(
      id: '', patientId: '', patientName: '', patientNic: '',
      pharmacyId: '', pharmacyName: '', medicineNote: '',
      status: status, createdAt: DateTime.now(),
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 6, height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 5),
          Text(req.statusLabel, style: AppText.label(color).copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

// ─── Package Status Badge ────────────────────────────────────────
class PackageBadge extends StatelessWidget {
  final PackageStatus status;
  const PackageBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = status == PackageStatus.active ? AppColors.active
        : status == PackageStatus.trial ? AppColors.trial : AppColors.inactive;
    final label = status == PackageStatus.active ? 'Active'
        : status == PackageStatus.trial ? 'Trial' : 'Inactive';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 6, height: 6, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 5),
        Text(label, style: AppText.label(color).copyWith(fontSize: 11)),
      ]),
    );
  }
}

// ─── Pharmacy Map Card ───────────────────────────────────────────
class PharmacyCard extends StatelessWidget {
  final Pharmacy pharmacy;
  final VoidCallback onTap;

  const PharmacyCard({super.key, required this.pharmacy, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: AppDecoration.card(),
        child: Row(
          children: [
            // Icon
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: pharmacy.status == PackageStatus.active
                      ? [AppColors.patientGradient1, AppColors.patientGradient2]
                      : [AppColors.gold, const Color(0xFFF97316)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.local_pharmacy_rounded, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(child: Text(pharmacy.name,
                        style: AppText.bodyMedium(null).copyWith(fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis)),
                    PackageBadge(status: pharmacy.status),
                  ]),
                  const SizedBox(height: 3),
                  Text(pharmacy.address, style: AppText.caption(null), overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(children: [
                    const Icon(Icons.star_rounded, color: AppColors.gold, size: 14),
                    const SizedBox(width: 3),
                    Text('${pharmacy.rating}', style: AppText.label(AppColors.gold)),
                    const SizedBox(width: 4),
                    Text('(${pharmacy.reviewCount})', style: AppText.caption(null)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: pharmacy.isOpen ? AppColors.active.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        pharmacy.isOpen ? 'Open' : 'Closed',
                        style: AppText.caption(pharmacy.isOpen ? AppColors.active : AppColors.textSecondary)
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}

// ─── Request Card ────────────────────────────────────────────────
class RequestCard extends StatelessWidget {
  final MedRequest request;
  final VoidCallback? onTap;

  const RequestCard({super.key, required this.request, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: AppDecoration.card(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(
                child: Text(request.pharmacyName,
                    style: AppText.bodyMedium(null).copyWith(fontWeight: FontWeight.w600)),
              ),
              StatusBadge(status: request.status),
            ]),
            const SizedBox(height: 6),
            Text(
              request.medicineNote.split('\n').first +
                  (request.medicineNote.contains('\n') ? '...' : ''),
              style: AppText.body(null),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Row(children: [
              const Icon(Icons.access_time_rounded, size: 13, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text(DemoData.timeAgo(request.createdAt), style: AppText.caption(null)),
              if (request.status == RequestStatus.accepted && request.readyInMinutes != null) ...[
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.statusAccepted.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('Ready in ~${request.readyInMinutes} mins',
                      style: AppText.caption(AppColors.statusAccepted).copyWith(fontWeight: FontWeight.w600)),
                ),
              ],
              if (request.status == RequestStatus.ready) ...[
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.statusReady.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('Show QR at pickup',
                      style: AppText.caption(AppColors.statusReady).copyWith(fontWeight: FontWeight.w600)),
                ),
              ],
              if (request.amount != null) ...[
                const Spacer(),
                Text('LKR ${request.amount!.toStringAsFixed(0)}',
                    style: AppText.bodyMedium(AppColors.patientPrimary)),
              ],
            ]),
            if (request.status == RequestStatus.rejected &&
                request.rejectionReason != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.statusRejected.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.statusRejected.withOpacity(0.2)),
                ),
                child: Text(request.rejectionReason!,
                    style: AppText.caption(AppColors.statusRejected)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ─── Stats Card ──────────────────────────────────────────────────
class StatsCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const StatsCard({
    super.key, required this.label, required this.value,
    required this.icon, required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppDecoration.card(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value, style: AppText.stat(AppColors.textPrimary).copyWith(fontSize: 22)),
          const SizedBox(height: 2),
          Text(label, style: AppText.caption(null)),
        ],
      ),
    );
  }
}

// ─── Section Header ──────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader({super.key, required this.title, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        children: [
          Text(title, style: AppText.heading3(null)),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              child: Text(action!, style: AppText.body(AppColors.patientMid)
                  .copyWith(fontWeight: FontWeight.w600)),
            ),
        ],
      ),
    );
  }
}
