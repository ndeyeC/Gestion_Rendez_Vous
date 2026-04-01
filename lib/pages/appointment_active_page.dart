import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';

class AppointmentActivePage extends StatelessWidget {
  final String name;
  final String specialty;
  final String? imageAsset;
  final String session;
  final String time;
  final String service;
  final int price;

  const AppointmentActivePage({Key? key, required this.name, required this.specialty, this.imageAsset, required this.session, required this.time, required this.service, required this.price}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Appointment'), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(28), child: AssetImageWithFallback(assetPath: imageAsset ?? 'assets/images/onboarding_doctors.png', width: 56, height: 56, fit: BoxFit.cover)),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.w700)), Text(specialty, style: const TextStyle(color: Colors.grey))])),
                Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(8)), child: Text(session)),
              ]),

              const SizedBox(height: 20),
              Text('Selected time', style: TextStyle(color: Colors.grey.shade700)),
              const SizedBox(height: 8),
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Text(time, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16))),

              const SizedBox(height: 16),
              Text('Selected service', style: TextStyle(color: Colors.grey.shade700)),
              const SizedBox(height: 8),
              Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(service), Text('\$$price', style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.green))])),

              const Spacer(),
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // For now just show confirmation
                    showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Confirmed'), content: const Text('Your appointment is booked.'), actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK'))]));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text('Continue', style: TextStyle(fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
