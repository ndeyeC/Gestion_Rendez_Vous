import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';
import 'doctor_detail_page.dart';

class DoctorsPage extends StatelessWidget {
  const DoctorsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
        leading: BackButton(onPressed: () => Navigator.of(context).pop()),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(child: Text('Search doctor by name', style: TextStyle(color: Colors.grey))),
                    Icon(Icons.tune, color: Colors.grey),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterChip(label: 'All', selected: true),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Cardio'),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Dentist'),
                    const SizedBox(width: 8),
                    _FilterChip(label: 'Physco Therapy'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: 6,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (ctx, idx) {
                    // placeholder data
                    final name = ['Dr. Mahmud Nik Hasan','Dr. Assane Diop','Dr. Saliou lo','Dr. Marietou Sarr','Dr. Ashley Wentworth','Dr. Daniela M'][idx % 6];
                    final subtitle = ['Cardiologist - Dhaka Medical College Hospital','Heart Surgeon - Khulna Medical College','Therapist - Khulna Medical City','Heart Surgeon - Akij Medical Hospital','ENT - City Hospital','Cardio Surgeon'][idx % 6];
                    final img = idx % 2 == 0 ? 'assets/images/onboarding_doctors.png' : 'assets/images/onboarding4.jpeg';

                    return ListTile(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DoctorDetailPage(name: name, specialty: subtitle, imageAsset: img))),
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: AssetImageWithFallback(assetPath: img, width: 56, height: 56, fit: BoxFit.cover)),
                      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _FilterChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: selected ? Colors.teal : Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.black87)),
    );
  }
}

