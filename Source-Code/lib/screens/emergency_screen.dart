import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  static const List<({String number, String title, String subtitle, IconData icon})>
      _helplines = [
    (
      number: '112',
      title: 'Unified Emergency',
      subtitle: 'Police, Fire & Ambulance nationwide',
      icon: Icons.emergency_rounded,
    ),
    (
      number: '100',
      title: 'Police',
      subtitle: 'Immediate law enforcement assistance',
      icon: Icons.local_police_outlined,
    ),
    (
      number: '108',
      title: 'Ambulance',
      subtitle: 'Medical & road accident response',
      icon: Icons.medical_services_outlined,
    ),
    (
      number: '1091',
      title: 'Women Helpline',
      subtitle: '24x7 support for women in distress',
      icon: Icons.shield_outlined,
    ),
    (
      number: '1098',
      title: 'Childline',
      subtitle: 'Emergency support for children',
      icon: Icons.child_care_rounded,
    ),
    (
      number: '1930',
      title: 'Cyber Crime Helpline',
      subtitle: 'Report online financial fraud immediately',
      icon: Icons.security_rounded,
    ),
  ];

  static const List<({String title, List<String> steps})> _guides = [
    (
      title: 'In Case of a Road Accident',
      steps: [
        'Ensure your own safety first and move to a safe spot if possible.',
        'Call 112 or 108 immediately and share your exact landmark.',
        'Do not move an injured person unless there is immediate danger (e.g. fire).',
        'Note vehicle details and take photos if safe to do so.',
      ],
    ),
    (
      title: 'In Case of Personal Safety Threat',
      steps: [
        'Move toward a crowded, well-lit area or nearby shop/police booth.',
        'Call 112 or 1091 (Women Helpline) and share live location with family.',
        'Use your phone’s emergency SOS shortcut (power button 3–5 times).',
      ],
    ),
    (
      title: 'In Case of Cyber Financial Fraud',
      steps: [
        'Call 1930 immediately (within the golden hour) to freeze the transaction.',
        'File a complaint at cybercrime.gov.in with transaction IDs and screenshots.',
        'Inform your bank to block compromised cards or UPI.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Assistance')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Important Emergency Numbers',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(_helplines.length, (index) {
                final item = _helplines[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FadeSlideTransition(
                    delay: Duration(milliseconds: 50 * (index + 1)),
                    child: Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.lightBlue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(item.icon, color: AppTheme.primaryBlue),
                        ),
                        title: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textDark,
                          ),
                        ),
                        subtitle: Text(
                          item.subtitle,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textMuted,
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryBlue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            item.number,
                            style: const TextStyle(
                              color: AppTheme.surfaceWhite,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 18),
              const Text(
                'Step-by-Step Guidance',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(_guides.length, (index) {
                final guide = _guides[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            guide.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.textDark,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ...List.generate(guide.steps.length, (stepIdx) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${stepIdx + 1}. ',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.primaryBlue,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      guide.steps[stepIdx],
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: AppTheme.textDark,
                                        height: 1.35,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
