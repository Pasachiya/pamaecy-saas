import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../../config/theme.dart';
import '../../data/demo_data.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../widgets/widgets.dart';
import 'pharmacy_detail_screen.dart';

class PatientHomeScreen extends StatefulWidget {
  const PatientHomeScreen({super.key});
  @override
  State<PatientHomeScreen> createState() => _PatientHomeScreenState();
}

class _PatientHomeScreenState extends State<PatientHomeScreen> {
  final _mapCtrl = MapController();
  String _filter = 'All';
  final _filters = ['All', 'Open Now', 'Rating 4+', 'Active Only'];
  int _notifCount = 2;

  List<Pharmacy> get _filtered {
    return DemoData.pharmacies.where((p) {
      if (p.status == PackageStatus.inactive) return false;
      if (_filter == 'Open Now') return p.isOpen;
      if (_filter == 'Rating 4+') return p.rating >= 4.0;
      if (_filter == 'Active Only') return p.status == PackageStatus.active;
      return true;
    }).toList();
  }

  Color _markerColor(PackageStatus s) =>
      s == PackageStatus.active ? AppColors.patientMid : AppColors.gold;

  @override
  Widget build(BuildContext context) {
    final user = context.read<AuthProvider>().currentUser!;
    final firstName = user.name.split(' ').first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ── Map fills screen ──────────────────────────────────
          FlutterMap(
            mapController: _mapCtrl,
            options: const MapOptions(
              initialCenter: LatLng(6.8935, 79.8525),
              initialZoom: 13.5,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.medimap.app',
              ),
              MarkerLayer(
                markers: _filtered.map((p) => Marker(
                  point: LatLng(p.lat, p.lng),
                  width: 110, height: 50,
                  child: GestureDetector(
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => PharmacyDetailScreen(pharmacy: p))),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _markerColor(p.status),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [BoxShadow(
                              color: _markerColor(p.status).withOpacity(0.4),
                              blurRadius: 8, offset: const Offset(0, 3),
                            )],
                          ),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.local_pharmacy_rounded, color: Colors.white, size: 12),
                            const SizedBox(width: 4),
                            Flexible(child: Text(p.name.split(' ').first,
                                style: AppText.caption(Colors.white)
                                    .copyWith(fontWeight: FontWeight.w700, fontSize: 10),
                                overflow: TextOverflow.ellipsis)),
                          ]),
                        ),
                        // Tail
                        Container(width: 2, height: 6, color: _markerColor(p.status)),
                        Container(width: 6, height: 6,
                            decoration: BoxDecoration(color: _markerColor(p.status), shape: BoxShape.circle)),
                      ],
                    ),
                  ),
                )).toList(),
              ),
            ],
          ),

          // ── Top bar ──────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                // Header card
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 12,
                          )],
                        ),
                        child: Row(children: [
                          Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              gradient: patientGradient(),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 16),
                          ),
                          const SizedBox(width: 10),
                          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Good morning, $firstName 👋',
                                style: AppText.bodyMedium(null).copyWith(fontWeight: FontWeight.w600)),
                            Text('Colombo, Western Province',
                                style: AppText.caption(null)),
                          ]),
                        ]),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Notifications
                    GestureDetector(
                      onTap: () => _showNotifications(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.08), blurRadius: 12,
                          )],
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            const Icon(Icons.notifications_rounded,
                                color: AppColors.textPrimary, size: 22),
                            if (_notifCount > 0) Positioned(
                              top: -4, right: -4,
                              child: Container(
                                width: 16, height: 16,
                                decoration: const BoxDecoration(
                                  color: AppColors.statusRejected,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text('$_notifCount',
                                      style: AppText.caption(Colors.white)
                                          .copyWith(fontSize: 9, fontWeight: FontWeight.w700)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
                ),

                // Filter chips
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: _filters.map((f) {
                      final sel = f == _filter;
                      return GestureDetector(
                        onTap: () => setState(() => _filter = f),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: sel ? AppColors.patientMid : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(
                              color: Colors.black.withOpacity(0.07), blurRadius: 6,
                            )],
                          ),
                          child: Text(f, style: AppText.label(sel ? Colors.white : AppColors.textSecondary)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),

          // ── Bottom sheet ─────────────────────────────────────
          DraggableScrollableSheet(
            initialChildSize: 0.28,
            minChildSize: 0.12,
            maxChildSize: 0.75,
            builder: (_, sc) => Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 24, spreadRadius: 0)],
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  // Drag handle
                  Container(width: 36, height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                    child: Row(children: [
                      Text('${_filtered.length} Nearby Pharmacies',
                          style: AppText.heading3(null)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.patientSurface,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(children: [
                          const Icon(Icons.sort_rounded, size: 14, color: AppColors.patientPrimary),
                          const SizedBox(width: 4),
                          Text('Sort', style: AppText.label(AppColors.patientPrimary)),
                        ]),
                      ),
                    ]),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: sc,
                      itemCount: _filtered.length,
                      itemBuilder: (_, i) => PharmacyCard(
                        pharmacy: _filtered[i],
                        onTap: () => Navigator.push(context,
                            MaterialPageRoute(builder: (_) =>
                                PharmacyDetailScreen(pharmacy: _filtered[i]))),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    setState(() => _notifCount = 0);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(width: 36, height: 4,
              decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Notifications', style: AppText.heading3(null)),
          ),
          ...DemoData.notifications.map((n) => ListTile(
            leading: Text(n.icon, style: const TextStyle(fontSize: 24)),
            title: Text(n.title, style: AppText.bodyMedium(null)),
            subtitle: Text(n.body, style: AppText.caption(null)),
            trailing: Text(DemoData.timeAgo(n.time), style: AppText.caption(null)),
          )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
