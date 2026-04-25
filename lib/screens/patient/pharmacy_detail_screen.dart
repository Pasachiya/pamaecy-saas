import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import '../../config/theme.dart';
import '../../models/models.dart';
import '../../widgets/widgets.dart';
import 'send_request_screen.dart';

class PharmacyDetailScreen extends StatelessWidget {
  final Pharmacy pharmacy;
  const PharmacyDetailScreen({super.key, required this.pharmacy});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Hero header
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.patientPrimary,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.2),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 18),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                    colors: pharmacy.status == PackageStatus.active
                        ? [AppColors.patientGradient1, AppColors.patientGradient2]
                        : [const Color(0xFF92400E), const Color(0xFFB45309)],
                  ),
                ),
                child: Stack(
                  children: [
                    // Background pattern
                    Positioned(right: -20, top: -20,
                      child: Container(width: 180, height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.06),
                        )),
                    ),
                    Positioned(right: 30, bottom: -40,
                      child: Container(width: 120, height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.06),
                        )),
                    ),
                    // Content
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 90, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(children: [
                            const Icon(Icons.local_pharmacy_rounded,
                                color: Colors.white, size: 20),
                            const SizedBox(width: 8),
                            Expanded(child: Text(pharmacy.name,
                                style: AppText.heading2(Colors.white))),
                            PackageBadge(status: pharmacy.status),
                          ]),
                          const SizedBox(height: 4),
                          Row(children: [
                            const Icon(Icons.location_on_rounded,
                                color: Colors.white54, size: 14),
                            const SizedBox(width: 4),
                            Text(pharmacy.address,
                                style: AppText.body(Colors.white.withOpacity(0.75))),
                          ]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Rating + Status Row
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: AppDecoration.card(),
                    child: Row(
                      children: [
                        // Rating
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Rating', style: AppText.caption(null)),
                          const SizedBox(height: 4),
                          Row(children: [
                            Text('${pharmacy.rating}',
                                style: AppText.stat(AppColors.gold).copyWith(fontSize: 28)),
                            const SizedBox(width: 8),
                            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              RatingBarIndicator(
                                rating: pharmacy.rating,
                                itemBuilder: (_, __) => const Icon(
                                    Icons.star_rounded, color: AppColors.gold),
                                itemCount: 5, itemSize: 16.0,
                              ),
                              const SizedBox(height: 2),
                              Text('${pharmacy.reviewCount} reviews',
                                  style: AppText.caption(null)),
                            ]),
                          ]),
                        ]),
                        const Spacer(),
                        Container(width: 1, height: 50, color: AppColors.divider),
                        const Spacer(),
                        // Open Status
                        Column(children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: pharmacy.isOpen
                                  ? AppColors.active.withOpacity(0.1)
                                  : Colors.grey.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              pharmacy.isOpen ? Icons.store_rounded : Icons.store_mall_directory_rounded,
                              color: pharmacy.isOpen ? AppColors.active : AppColors.textSecondary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(pharmacy.isOpen ? 'Open Now' : 'Closed',
                              style: AppText.label(
                                  pharmacy.isOpen ? AppColors.active : AppColors.textSecondary)),
                          Text(pharmacy.hours, style: AppText.caption(null)),
                        ]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Info cards row
                  Row(children: [
                    Expanded(child: _InfoTile(
                      icon: Icons.phone_rounded,
                      label: 'Contact',
                      value: pharmacy.phone,
                      color: AppColors.adminMid,
                    )),
                    const SizedBox(width: 12),
                    Expanded(child: _InfoTile(
                      icon: Icons.location_city_rounded,
                      label: 'District',
                      value: pharmacy.district,
                      color: AppColors.staffMid,
                    )),
                  ]),
                  const SizedBox(height: 14),

                  // Specialties
                  Text('Specialties', style: AppText.heading3(null)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: pharmacy.specialties.map((s) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.patientSurface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.patientMid.withOpacity(0.3)),
                      ),
                      child: Text(s, style: AppText.label(AppColors.patientPrimary)),
                    )).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Reviews teaser
                  Text('Recent Reviews', style: AppText.heading3(null)),
                  const SizedBox(height: 10),
                  ...[
                    _ReviewTile(name: 'Chamara W.', rating: 5.0, comment: 'Excellent service! Staff very helpful.', time: '2 days ago'),
                    _ReviewTile(name: 'Priyanka S.', rating: 4.0, comment: 'Good stock availability. Quick response.', time: '5 days ago'),
                    _ReviewTile(name: 'Ashan R.', rating: 5.0, comment: 'Love the MediMap request system!', time: '1 week ago'),
                  ],
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom CTA
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16)],
        ),
        child: Row(children: [
          // Call button
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.divider),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.phone_rounded, color: AppColors.patientPrimary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => SendRequestScreen(pharmacy: pharmacy))),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: patientGradient(),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(
                    color: AppColors.patientPrimary.withOpacity(0.35),
                    blurRadius: 16, offset: const Offset(0, 6),
                  )],
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                  const SizedBox(width: 8),
                  Text('Send Prescription Request', style: AppText.button(Colors.white)),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _InfoTile({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: AppDecoration.card(),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 16),
        ),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: AppText.caption(null)),
          Text(value, style: AppText.bodyMedium(null).copyWith(fontSize: 12),
              overflow: TextOverflow.ellipsis),
        ])),
      ]),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final String name, comment, time;
  final double rating;
  const _ReviewTile({required this.name, required this.rating, required this.comment, required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: AppDecoration.card(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(radius: 16, backgroundColor: AppColors.patientSurface,
            child: Text(name[0], style: AppText.label(AppColors.patientPrimary))),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: AppText.bodyMedium(null)),
            RatingBarIndicator(rating: rating, itemBuilder: (_, __) =>
              const Icon(Icons.star_rounded, color: AppColors.gold),
              itemCount: 5, itemSize: 12),
          ])),
          Text(time, style: AppText.caption(null)),
        ]),
        const SizedBox(height: 8),
        Text(comment, style: AppText.body(null)),
      ]),
    );
  }
}
