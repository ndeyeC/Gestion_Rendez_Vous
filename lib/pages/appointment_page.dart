import 'package:flutter/material.dart';
import '../widgets/asset_fallback.dart';
import 'patient_details_page.dart';

class AppointmentPage extends StatefulWidget {
  final String name;
  final String specialty;
  final String? imageAsset;

  const AppointmentPage({Key? key, required this.name, required this.specialty, this.imageAsset}) : super(key: key);

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  String _session = 'Morning';
  String? _selectedTime;
  String? _selectedService;

  final Map<String, List<String>> _times = {
    'Morning': ['09:00 AM', '09:30 AM', '10:00 AM', '10:30 AM', '11:00 AM'],
    'Evening': ['04:00 PM', '04:30 PM', '05:00 PM', '05:30 PM']
  };

  final Map<String, int> _price = {'Voice': 10, 'Messaging': 5, 'Video': 20};

  @override
  Widget build(BuildContext context) {
    final times = _times[_session]!;
    final canContinue = _selectedTime != null && _selectedService != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Appointment'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: AssetImageWithFallback(
                              assetPath: widget.imageAsset ?? 'assets/images/onboarding_doctors.png',
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover
                            )
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.name,
                                  style: const TextStyle(fontWeight: FontWeight.w700)
                                ),
                                Text(
                                  widget.specialty,
                                  style: const TextStyle(color: Colors.grey)
                                )
                              ]
                            )
                          ),
                        ]
                      ),

                      const SizedBox(height: 18),

                      // Session chips
                      Row(
                        children: [
                          _sessionChip('Morning'),
                          const SizedBox(width: 8),
                          _sessionChip('Evening'),
                        ]
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: times.map((t) => ChoiceChip(
                          label: Text(t),
                          selected: _selectedTime == t,
                          onSelected: (_) => setState(() => _selectedTime = t)
                        )).toList()
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Fees information',
                        style: TextStyle(fontWeight: FontWeight.w700)
                      ),
                      const SizedBox(height: 8),

                      // Services
                      Column(
                        children: _price.keys.map((k) => _serviceTile(k)).toList()
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 8.0, bottom: 0),
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: canContinue ? () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => PatientDetailsPage(
                          name: widget.name,
                          specialty: widget.specialty,
                          imageAsset: widget.imageAsset,
                          session: _session,
                          time: _selectedTime!,
                          service: _selectedService!,
                          price: _price[_selectedService!]!,
                        )
                      ));
                    } : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: canContinue ? Colors.teal : Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)
                      )
                    ),
                    child: Text(
                      canContinue ? 'Continue' : 'Select time & service',
                      style: TextStyle(
                        color: canContinue ? Colors.white : Colors.black54,
                        fontSize: 16
                      )
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _sessionChip(String label) => ChoiceChip(
    label: Text(label),
    selected: _session == label,
    onSelected: (_) => setState(() {
      _session = label;
      _selectedTime = null;
    })
  );

  Widget _serviceTile(String key) {
    final selected = _selectedService == key;
    return GestureDetector(
      onTap: () => setState(() => _selectedService = key),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.orange.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? Colors.orange.shade200 : Colors.grey.shade200
          )
        ),
        child: ListTile(
          leading: _serviceIcon(key),
          title: Text(key),
          subtitle: const Text('Can messaging with doctor.'),
          trailing: Text(
            '\$${_price[key]}',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Colors.green
            )
          ),
        ),
      ),
    );
  }

  Widget _serviceIcon(String key) {
    switch (key) {
      case 'Voice':
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.purple.shade50,
            borderRadius: BorderRadius.circular(8)
          ),
          child: const Icon(Icons.call, color: Colors.purple)
        );
      case 'Messaging':
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(8)
          ),
          child: const Icon(Icons.message, color: Colors.orange)
        );
      default:
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.purple.shade50,
            borderRadius: BorderRadius.circular(8)
          ),
          child: const Icon(Icons.videocam, color: Colors.purple)
        );
    }
  }
}

class AppointmentOverview extends StatelessWidget {
  const AppointmentOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Appointments'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0
      ),
      body: const Center(
        child: Text('Your upcoming appointments will appear here')
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}