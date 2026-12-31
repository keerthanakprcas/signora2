import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../models/safety_tip_model.dart';

class SafetyTipsScreen extends StatefulWidget {
  final String initialCategory;

  const SafetyTipsScreen({
    super.key,
    this.initialCategory = 'Road',
  });

  @override
  State<SafetyTipsScreen> createState() => _SafetyTipsScreenState();
}

class _SafetyTipsScreenState extends State<SafetyTipsScreen> {
  late String _selectedCategory;

  static const List<String> _categories = [
    'Road',
    'Personal',
    'Cyber',
    'Emergency',
  ];

  static const List<SafetyTip> _tips = [
    SafetyTip(
      category: 'Road',
      title: 'Wear Reflective Gear at Night',
      description:
          'Low visibility causes a large share of night-time road accidents for pedestrians and two-wheeler riders.',
      actionStep:
          'Use bright clothing or reflective strips and keep headlights/taillights working.',
      icon: Icons.directions_car_outlined,
    ),
    SafetyTip(
      category: 'Road',
      title: 'Keep Safe Following Distance',
      description:
          'Tailgating leaves no reaction time when the vehicle ahead brakes suddenly.',
      actionStep:
          'Follow the 3-second rule in normal weather and double it in rain.',
      icon: Icons.social_distance_rounded,
    ),
    SafetyTip(
      category: 'Personal',
      title: 'Share Live Location During Late Travel',
      description:
          'Keeping a trusted family member or friend informed adds an immediate layer of safety.',
      actionStep:
          'Share your live trip status and vehicle number before boarding cabs or autos.',
      icon: Icons.location_on_outlined,
    ),
    SafetyTip(
      category: 'Personal',
      title: 'Stay Alert in Crowded Places',
      description:
          'Distracted walking or keeping valuables in outer pockets increases theft risk.',
      actionStep:
          'Keep bags zipped in front of you and avoid using headphones at high volume.',
      icon: Icons.visibility_outlined,
    ),
    SafetyTip(
      category: 'Cyber',
      title: 'Never Share OTPs or Bank PINs',
      description:
          'Legitimate banks, police, or delivery agents never ask for your OTP, CVV, or UPI PIN.',
      actionStep:
          'Report financial cyber fraud immediately at cybercrime.gov.in or call 1930.',
      icon: Icons.lock_outline_rounded,
    ),
    SafetyTip(
      category: 'Cyber',
      title: 'Enable Two-Factor Authentication (2FA)',
      description:
          'Passwords alone can be leaked; 2FA blocks unauthorized logins to email and social accounts.',
      actionStep:
          'Turn on app-based 2FA and review active login sessions regularly.',
      icon: Icons.security_rounded,
    ),
    SafetyTip(
      category: 'Emergency',
      title: 'Know India’s Unified Emergency Number (112)',
      description:
          '112 connects you to Police, Fire, and Ambulance services nationwide, even from a locked phone.',
      actionStep:
          'Save 112, Women Helpline (1091), and Ambulance (108) in speed dial.',
      icon: Icons.emergency_outlined,
    ),
    SafetyTip(
      category: 'Emergency',
      title: 'Stay Calm & Share Exact Landmarks',
      description:
          'Clear location details help emergency responders reach you much faster.',
      actionStep:
          'State your nearest landmark, street name, and nature of the emergency first.',
      icon: Icons.phone_in_talk_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = _categories.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Road';
  }

  @override
  Widget build(BuildContext context) {
    final filtered =
        _tips.where((t) => t.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Safety Tips'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            SizedBox(
              height: 42,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = _selectedCategory == cat;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppTheme.primaryBlue,
                    backgroundColor: AppTheme.surfaceWhite,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? AppTheme.surfaceWhite
                          : AppTheme.textDark,
                      fontWeight: FontWeight.w600,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                      ),
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final tip = filtered[index];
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
                                  child: Icon(
                                    tip.icon,
                                    color: AppTheme.primaryBlue,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    tip.title,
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
                              tip.description,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppTheme.textDark,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.backgroundWhite,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline_rounded,
                                    size: 18,
                                    color: AppTheme.primaryBlue,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Action: ${tip.actionStep}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppTheme.textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
