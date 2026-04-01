import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'appointment_detail_page.dart';
import '../services/appointment_service.dart';

class MyAppointmentsPage extends StatefulWidget {
  const MyAppointmentsPage({Key? key}) : super(key: key);

  @override
  State<MyAppointmentsPage> createState() => _MyAppointmentsPageState();
}

class _MyAppointmentsPageState extends State<MyAppointmentsPage> {
  final AppointmentService _appointmentService = AppointmentService();
  bool _showUpcoming = true;

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return 'Date not available';
    
    final date = timestamp.toDate();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final tomorrow = today.add(const Duration(days: 1));
    final appointmentDate = DateTime(date.year, date.month, date.day);

    if (appointmentDate == today) {
      return 'Today - ${DateFormat('d MMMM, yyyy').format(date)}';
    } else if (appointmentDate == yesterday) {
      return 'Yesterday - ${DateFormat('d MMMM, yyyy').format(date)}';
    } else if (appointmentDate == tomorrow) {
      return 'Tomorrow - ${DateFormat('d MMMM, yyyy').format(date)}';
    } else {
      return DateFormat('EEEE - d MMMM, yyyy').format(date);
    }
  }

  Map<String, List<DocumentSnapshot>> _groupAppointmentsByDate(
    List<DocumentSnapshot> appointments,
  ) {
    final Map<String, List<DocumentSnapshot>> grouped = {};

    for (var appointment in appointments) {
      final data = appointment.data() as Map<String, dynamic>;
      final dateStr = _formatDate(data['createdAt'] as Timestamp?);

      if (!grouped.containsKey(dateStr)) {
        grouped[dateStr] = [];
      }
      grouped[dateStr]!.add(appointment);
    }

    return grouped;
  }

  bool _isUpcoming(Map<String, dynamic> data) {
    final status = data['status'] as String?;
    return status != 'completed' && status != 'cancelled';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My appointments',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.teal),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: _ToggleButton(
                    text: 'Upcoming',
                    isSelected: _showUpcoming,
                    onTap: () => setState(() => _showUpcoming = true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ToggleButton(
                    text: 'Past',
                    isSelected: !_showUpcoming,
                    onTap: () => setState(() => _showUpcoming = false),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _appointmentService.getUserAppointments(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 60,
                          color: Colors.red.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading appointments',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          snapshot.error.toString(),
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Colors.teal,
                    ),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No appointments yet',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Book your first appointment',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final allAppointments = snapshot.data!.docs;
                final filteredAppointments = allAppointments.where((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  return _showUpcoming ? _isUpcoming(data) : !_isUpcoming(data);
                }).toList();

                if (filteredAppointments.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_busy,
                          size: 80,
                          color: Colors.grey.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _showUpcoming
                              ? 'No upcoming appointments'
                              : 'No past appointments',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final groupedAppointments = _groupAppointmentsByDate(
                  filteredAppointments,
                );

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: groupedAppointments.length,
                  itemBuilder: (context, index) {
                    final dateStr = groupedAppointments.keys.elementAt(index);
                    final appointments = groupedAppointments[dateStr]!;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12, top: 8),
                          child: Text(
                            dateStr,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        ...appointments.map(
                          (appointment) => _AppointmentCard(
                            appointmentDoc: appointment,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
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
              isActive: false,
              onTap: () => Navigator.pop(context),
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
              isActive: true,
              onTap: () {},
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

class _ToggleButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleButton({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final DocumentSnapshot appointmentDoc;

  const _AppointmentCard({required this.appointmentDoc});

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
      case 'accepted':
        return Colors.green;
      case 'pending':
      case 'in progress':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      case 'completed':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getServiceIcon(String? service) {
    if (service == null) return Icons.medical_services;
    
    final serviceLower = service.toLowerCase();
    if (serviceLower.contains('video')) return Icons.videocam;
    if (serviceLower.contains('voice') || serviceLower.contains('call')) {
      return Icons.phone;
    }
    if (serviceLower.contains('message') || serviceLower.contains('chat')) {
      return Icons.message;
    }
    return Icons.medical_services;
  }

  Color _getServiceIconColor(String? service) {
    if (service == null) return Colors.teal;
    
    final serviceLower = service.toLowerCase();
    if (serviceLower.contains('video')) return Colors.purple;
    if (serviceLower.contains('voice') || serviceLower.contains('call')) {
      return Colors.blue;
    }
    if (serviceLower.contains('message') || serviceLower.contains('chat')) {
      return Colors.orange;
    }
    return Colors.teal;
  }

  @override
  Widget build(BuildContext context) {
    final data = appointmentDoc.data() as Map<String, dynamic>;
    final doctorName = data['doctorName'] ?? 'Unknown Doctor';
    final specialty = data['doctorSpecialty'] ?? 'General Practitioner';
    final status = data['status'] ?? 'pending';
    final service = data['service'] ?? 'Consultation';
    final time = data['time'] ?? 'Time not set';
    final session = data['session'] ?? '';
    final imageAsset = data['doctorImage'];

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AppointmentDetailPage(
              appointmentId: appointmentDoc.id, 
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: imageAsset != null
                      ? Image.asset(
                          imageAsset,
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return _buildPlaceholderImage();
                          },
                        )
                      : _buildPlaceholderImage(),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: _getServiceIconColor(service),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _getServiceIcon(service),
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(width: 14),

            // Doctor info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          service,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          status[0].toUpperCase() + status.substring(1),
                          style: TextStyle(
                            color: _getStatusColor(status),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    doctorName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${session.isNotEmpty ? "$session - " : ""}$time',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.person, size: 40, color: Colors.grey),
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