import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import 'doctor_detail_page.dart';
import 'doctors_page.dart';
import 'my_appointments_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.grey.shade200,
                    child: ClipOval(
                      child: AssetImageWithFallback(
                        assetPath: 'assets/images/logo.jpeg',
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Builder(builder: (ctx) {
                          final auth =
                              Provider.of<AuthService>(ctx, listen: false);
                          final user = auth.currentUser;
                          final display =
                              user?.displayName ?? user?.email ?? 'User';
                          return Text(display,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w700));
                        }),
                        const SizedBox(height: 4),
                        const Text('Find your suitable doctor here',
                            style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(Icons.calendar_today, color: Colors.teal),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Search
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text('Search doctor, categories, topic...',
                          style: TextStyle(color: Colors.grey)),
                    ),
                    Icon(Icons.filter_list, color: Colors.grey),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 0),
                      const Text('Specialist',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 12),

                      SizedBox(
                        height: 92,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _SpecialistCard(
                                color: Colors.teal,
                                title: 'Cardio Specialist',
                                subtitle: '27 Doctors',
                                icon: Icons.favorite),
                            const SizedBox(width: 12),
                            _SpecialistCard(
                                color: Colors.indigo,
                                title: 'Heart Issue',
                                subtitle: '43 Doctors',
                                icon: Icons.favorite_border),
                            const SizedBox(width: 12),
                            _SpecialistCard(
                                color: Colors.orange,
                                title: 'Dental Care',
                                subtitle: '19 Doctors',
                                  icon: Icons.medical_services), 
                            const SizedBox(width: 12),
                            _SpecialistCard(
                                color: Colors.purple,
                                title: 'Physio Therapy',
                                subtitle: '07 Doctors',
                                icon: Icons.accessibility),
                            const SizedBox(width: 12),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        height: 84,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _InfoCard(
                                title: 'Cardio Issues?',
                                subtitle:
                                    'For cardio patient here can easily contact with doctor. Can chat & live chat.',
                                priceTag: '\$100'),
                            const SizedBox(width: 12),
                            _InfoCard(
                                title: 'Dental Treatment',
                                subtitle:
                                    'For Dental patient here can easily contact with doctor. Can chat & live chat.'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Top doctors',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                          GestureDetector(
                            onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                    builder: (_) => const DoctorsPage())),
                            child: const Text('View all',
                                style: TextStyle(color: Colors.grey)),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        height: 110,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _DoctorTile(
                                name: 'Dr. Saliou Lo',
                                specialty: 'Heart Surgeon',
                                imageAsset:
                                    'assets/images/onboarding_doctors.png'),
                            const SizedBox(width: 12),
                            _DoctorTile(
                                name: 'Dr. Daniela M',
                                specialty: 'Cardio Surgeon',
                                imageAsset: 'assets/images/onboarding4.jpeg'),
                            const SizedBox(width: 12),
                            _DoctorTile(
                                name: 'Dr. Maissa',
                                specialty: 'Dental',
                                imageAsset: 'assets/images/onboarding5.jpeg'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        height: 70,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavBarItem(
              icon: Icons.home,
              isActive: true,
              onTap: () {},
            ),
            _NavBarItem(
              icon: Icons.notifications_none,
              isActive: false,
              onTap: () {},
            ),
            _NavBarItem(
              icon: Icons.search,
              isActive: false,
              onTap: () {},
            ),
            _NavBarItem(
              icon: Icons.chat_bubble_outline,
              isActive: false,
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => const MyAppointmentsPage(),
                ));
              },
            ),
            _NavBarItem(
              icon: Icons.apps,
              isActive: false,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? Colors.teal.shade50 : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.teal : Colors.grey.shade400,
          size: 26,
        ),
      ),
    );
  }
}

class _SpecialistCard extends StatelessWidget {
  final Color color;
  final String title;
  final String subtitle;
  final IconData icon;

  const _SpecialistCard(
      {required this.color,
      required this.title,
      required this.subtitle,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
       color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 12)),
                const SizedBox(height: 6),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? priceTag;

  const _InfoCard(
      {required this.title, required this.subtitle, this.priceTag});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          if (priceTag != null)
            Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.green.shade700,
                  borderRadius: BorderRadius.circular(8)),
              child: Text(priceTag!,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }
}

class _DoctorTile extends StatelessWidget {
  final String name;
  final String specialty;
  final String? imageAsset;

  const _DoctorTile(
      {required this.name, required this.specialty, this.imageAsset});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => DoctorDetailPage(
                name: name, specialty: specialty, imageAsset: imageAsset)));
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 96,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: imageAsset != null
                  ? AssetImageWithFallback(
                      assetPath: imageAsset!,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      fallback: const CircleAvatar(
                          radius: 24, backgroundColor: Colors.grey))
                  : const CircleAvatar(radius: 24, backgroundColor: Colors.grey),
            ),
            const SizedBox(height: 6),
            Flexible(
                child: Text(name,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center)),
            const SizedBox(height: 4),
            Flexible(
                child: Text(specialty,
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                    textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}