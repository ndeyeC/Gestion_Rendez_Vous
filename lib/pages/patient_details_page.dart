import 'package:flutter/material.dart';
import 'payment_page.dart';
import '../widgets/asset_fallback.dart';
import '../services/appointment_service.dart';

class PatientDetailsPage extends StatefulWidget {
  final String name;
  final String specialty;
  final String? imageAsset;
  final String session;
  final String time;
  final String service;
  final int price;

  const PatientDetailsPage({
    Key? key,
    required this.name,
    required this.specialty,
    this.imageAsset,
    required this.session,
    required this.time,
    required this.service,
    required this.price
  }) : super(key: key);

  @override
  State<PatientDetailsPage> createState() => _PatientDetailsPageState();
}

class _PatientDetailsPageState extends State<PatientDetailsPage> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _problemController = TextEditingController();
  final AppointmentService _appointmentService = AppointmentService();
  
  String? _ageRange;
  String? _gender;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _problemController.dispose();
    super.dispose();
  }

  bool get _canContinue =>
      (_ageRange != null) && (_phoneController.text.trim().isNotEmpty);

  Future<void> _saveAndContinue() async {
    if (!_canContinue) return;

    setState(() => _isLoading = true);

    try {
      final appointmentId = await _appointmentService.createAppointment(
        patientName: _nameController.text.trim().isEmpty 
            ? 'Not provided' 
            : _nameController.text.trim(),
        patientPhone: _phoneController.text.trim(),
        ageRange: _ageRange!,
        gender: _gender,
        problem: _problemController.text.trim().isEmpty 
            ? 'Not specified' 
            : _problemController.text.trim(),
        doctorName: widget.name,
        doctorSpecialty: widget.specialty,
        doctorImage: widget.imageAsset,
        session: widget.session,
        time: widget.time,
        service: widget.service,
        price: widget.price,
      );

      if (!mounted) return;

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => PaymentPage(
            doctorName: widget.name,
            price: widget.price,
            appointmentId: appointmentId, 
          )
        )
      );
    } catch (e) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patient's details"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Doctor info
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: AssetImageWithFallback(
                              assetPath: widget.imageAsset ?? 
                                  'assets/images/onboarding_doctors.png',
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              fallback: Container(
                                width: 56,
                                height: 56,
                                color: Colors.grey.shade300,
                                child: const Icon(Icons.person),
                              ),
                            )
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                  )
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.specialty,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  )
                                ),
                              ]
                            )
                          ),
                        ]
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        'Name',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          border: UnderlineInputBorder(),
                          hintText: 'Your name (optional)'
                        )
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Select your age range *',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: ['10+', '20+', '30+', '40+', '50+', '60+']
                            .map((e) => ChoiceChip(
                                  label: Text(e),
                                  selected: _ageRange == e,
                                  selectedColor: const Color(0xFF0EA67B),
                                  labelStyle: TextStyle(
                                    color: _ageRange == e 
                                        ? Colors.white 
                                        : Colors.black,
                                  ),
                                  onSelected: (_) =>
                                      setState(() => _ageRange = e)
                                ))
                            .toList()
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Phone number *',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          border: UnderlineInputBorder(),
                          hintText: 'Enter your phone number'
                        ),
                        onChanged: (_) => setState(() {})
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Gender',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          ChoiceChip(
                            label: const Text('Male'),
                            selected: _gender == 'Male',
                            selectedColor: const Color(0xFF0EA67B),
                            labelStyle: TextStyle(
                              color: _gender == 'Male' 
                                  ? Colors.white 
                                  : Colors.black,
                            ),
                            onSelected: (_) => setState(() => _gender = 'Male')
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Female'),
                            selected: _gender == 'Female',
                            selectedColor: const Color(0xFF0EA67B),
                            labelStyle: TextStyle(
                              color: _gender == 'Female' 
                                  ? Colors.white 
                                  : Colors.black,
                            ),
                            onSelected: (_) =>
                                setState(() => _gender = 'Female')
                          ),
                        ]
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Write your problem',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 150,
                        child: TextField(
                          controller: _problemController,
                          maxLines: null,
                          expands: true,
                          textAlignVertical: TextAlignVertical.top,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Tell doctor about your problem (optional)'
                          )
                        )
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _canContinue && !_isLoading
                      ? _saveAndContinue
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _canContinue && !_isLoading
                        ? const Color(0xFF0EA67B)
                        : Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _canContinue ? 'Continue' : 'Fill required fields',
                          style: TextStyle(
                            color: _canContinue ? Colors.white : Colors.black54,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          )
                        ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}