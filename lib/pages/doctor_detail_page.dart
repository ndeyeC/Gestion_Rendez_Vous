import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';
import 'appointment_page.dart';
import 'edit_profile_page.dart'; // Assurez-vous d'importer votre page d'édition de profil

class DoctorDetailPage extends StatelessWidget {
  final String name;
  final String specialty;
  final String? imageAsset;

  const DoctorDetailPage({Key? key, required this.name, required this.specialty, this.imageAsset}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        foregroundColor: Colors.black, 
        leading: BackButton(onPressed: () => Navigator.of(context).pop())
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigation vers la page d'édition de profil avec les infos du docteur
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => EditProfilePage(
                              name: name,
                              specialty: specialty,
                              imageAsset: imageAsset,
                            ),
                          ),
                        );
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28), 
                        child: AssetImageWithFallback(
                          assetPath: imageAsset ?? 'assets/images/onboarding_doctors.png', 
                          width: 72, 
                          height: 72, 
                          fit: BoxFit.cover
                        )
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 6),
                          Text(specialty, style: const TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.teal, borderRadius: BorderRadius.circular(16)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _StatTile(title: '1000+', subtitle: 'Patients'),
                    _StatTile(title: '5 Years', subtitle: 'Experiences'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('About doctor', style: TextStyle(fontWeight: FontWeight.w700)),
                    SizedBox(height: 8),
                    Text('Dr. Mahmud Nik is the top most Cardiologist specialist in Dhaka Medical College Hospital at Dhaka. He achieved several awards for his wonderful contribution in his own field. He is available for private consultation.', style: TextStyle(color: Colors.grey)),
                    SizedBox(height: 12),
                    Text('Working time', style: TextStyle(fontWeight: FontWeight.w700)),
                    SizedBox(height: 6),
                    Text('Mon - Fri 09:00 AM - 08:00 PM', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _DateChip(day: 'Mon', date: '10', selected: true),
                    const SizedBox(width: 8),
                    _DateChip(day: 'Tue', date: '11'),
                    const SizedBox(width: 8),
                    _DateChip(day: 'Wed', date: '12'),
                    const SizedBox(width: 8),
                    _DateChip(day: 'Thu', date: '13'),
                    const SizedBox(width: 8),
                    _DateChip(day: 'Fri', date: '14'),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (_) => AppointmentPage(name: name, specialty: specialty, imageAsset: imageAsset)));
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 16)),
                        child: const Text('Book appointment', style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String title;
  final String subtitle;
  const _StatTile({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}

class _DateChip extends StatelessWidget {
  final String day;
  final String date;
  final bool selected;

  const _DateChip({required this.day, required this.date, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: BoxDecoration(color: selected ? Colors.teal : Colors.white, borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [Text(day, style: TextStyle(color: selected ? Colors.white70 : Colors.grey, fontSize: 12)), const SizedBox(height: 8), Text(date, style: TextStyle(color: selected ? Colors.white : Colors.black, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}