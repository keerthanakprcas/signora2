import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../models/traffic_rule_model.dart';

class TrafficRulesScreen extends StatelessWidget {
  const TrafficRulesScreen({super.key});

  static const List<TrafficRule> _rules = [
    TrafficRule(
      title: 'Helmet & Seatbelt Mandatory',
      explanation:
          'Under Section 129 & 194B of the Motor Vehicles Act, two-wheeler riders and pillion passengers must wear BIS-certified helmets, and car occupants must wear seatbelts.',
      example:
          'Riding a scooter to a nearby market without strapping your helmet still counts as a violation.',
      safetyTip:
          'Always fasten the helmet chin strap and ensure rear-seat passengers wear seatbelts.',
      penalty: '₹1,000 fine (plus 3-month licence suspension for helmet violations)',
      icon: Icons.sports_motorsports_rounded,
    ),
    TrafficRule(
      title: 'Obey Speed Limits',
      explanation:
          'Vehicles must stay within posted speed limits based on road type (residential, city, or highway) under Section 112.',
      example:
          'Driving at 70 km/h in a 40 km/h school zone is overspeeding even if the road looks empty.',
      safetyTip:
          'Slow down near schools, hospitals, and pedestrian crossings.',
      penalty: '₹1,000–₹2,000 fine for light motor vehicles',
      icon: Icons.speed_rounded,
    ),
    TrafficRule(
      title: 'No Drunk Driving',
      explanation:
          'Driving with blood alcohol content (BAC) above 30 mg per 100 ml of blood is a serious offence under Section 185.',
      example:
          'Driving home after two drinks at a party can exceed the legal BAC limit.',
      safetyTip:
          'Use a cab, designated driver, or public transport whenever you consume alcohol.',
      penalty: '₹10,000 fine and/or up to 6 months imprisonment (first offence)',
      icon: Icons.no_drinks_rounded,
    ),
    TrafficRule(
      title: 'Red Light & Zebra Crossing',
      explanation:
          'Stopping behind the white stop line at red signals and yielding to pedestrians at zebra crossings is mandatory.',
      example:
          'Stopping your bike on top of the zebra crossing blocks pedestrians and is a signal violation.',
      safetyTip:
          'Anticipate amber lights early instead of accelerating to beat the red signal.',
      penalty: '₹1,000–₹5,000 fine (dangerous driving)',
      icon: Icons.traffic_rounded,
    ),
    TrafficRule(
      title: 'No Mobile Phone While Driving',
      explanation:
          'Using a handheld phone for calls, texting, or browsing while driving is prohibited under Section 184.',
      example:
          'Checking a message while waiting in slow-moving traffic is still punishable.',
      safetyTip:
          'Pull over safely to a designated spot before answering calls or messages.',
      penalty: '₹5,000 fine (first offence)',
      icon: Icons.phonelink_erase_rounded,
    ),
    TrafficRule(
      title: 'Carry Valid Documents',
      explanation:
          'Drivers must carry a valid Driving Licence, Registration Certificate (RC), Insurance, and PUC certificate (physical or DigiLocker/mParivahan).',
      example:
          'Digital copies in DigiLocker or mParivahan are legally valid across India.',
      safetyTip:
          'Set calendar reminders for insurance and PUC renewals.',
      penalty: '₹500–₹5,000 depending on the missing document',
      icon: Icons.badge_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Indian Traffic Rules'),
      ),
      body: SafeArea(
        child: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemCount: _rules.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (context, index) {
            final rule = _rules[index];
            return FadeSlideTransition(
              delay: Duration(milliseconds: 60 * (index + 1)),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppTheme.lightBlue,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(rule.icon, color: AppTheme.primaryBlue),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              rule.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        rule.explanation,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppTheme.textDark,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _InfoRow(
                        label: 'Example',
                        text: rule.example,
                        icon: Icons.lightbulb_outline_rounded,
                      ),
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: 'Safety Tip',
                        text: rule.safetyTip,
                        icon: Icons.health_and_safety_outlined,
                      ),
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: 'Penalty',
                        text: rule.penalty,
                        icon: Icons.info_outline_rounded,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String text;
  final IconData icon;

  const _InfoRow({
    required this.label,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTheme.backgroundWhite,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryBlue),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textMuted,
                  height: 1.35,
                ),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textDark,
                    ),
                  ),
                  TextSpan(text: text),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
