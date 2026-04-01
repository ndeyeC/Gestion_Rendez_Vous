import 'package:flutter/material.dart';
import 'registration_form_page.dart';
import '../widgets/asset_fallback.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final PageController _pc = PageController();
  int _page = 0;

  final List<Map<String, String>> _pages = [
    {
      'image': 'assets/images/onboarding3.jpeg',
      'title': 'Thousands of doctors',
      'desc': 'Access thousands of Doctors instantly. You can easily contact with the doctors and contact for your needs.'
    },
    {
      'image': 'assets/images/onboarding4.jpeg',
      'title': 'Live talk with doctor',
      'desc': 'Easily connect with doctor and start video chat for your better treatment & Prescription.'
    },
    {
      'image': 'assets/images/onboarding5.jpeg',
      'title': 'Chat with doctors',
      'desc': 'Book an appointment with doctor. Chat with doctor via appointment letter. Get consultent.'
    },
  ];

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (i) {
        final bool active = i == _page;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: active ? 10 : 6,
          height: active ? 10 : 6,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0EA67B) : Colors.grey.shade300,
            shape: BoxShape.circle
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.50,
              child: PageView.builder(
                controller: _pc,
                itemCount: _pages.length,
                onPageChanged: (p) => setState(() => _page = p),
                itemBuilder: (context, index) {
                  return ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(28),
                      bottomRight: Radius.circular(28)
                    ),
                    child: AssetImageWithFallback(
                      assetPath: _pages[index]['image']!,
                      fit: BoxFit.cover,
                      fallback: Container(color: Colors.grey.shade200),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              _pages[_page]['title']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600
                              )
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _pages[_page]['desc']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.black54)
                            ),
                            const SizedBox(height: 18),
                            _buildDots(),
                          ],
                        ),

                        // Buttons
                        Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0EA67B),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)
                                  )
                                ),
                                onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const RegistrationFormPage()
                                  )
                                ),
                                child: const Text(
                                  'Get started',
                                  style: TextStyle(fontSize: 16, color: Colors.white)
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Skip for now',
                                style: TextStyle(color: Colors.black54)
                              )
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}