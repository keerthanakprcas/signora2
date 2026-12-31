import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../models/legal_right_model.dart';

class LegalRightsScreen extends StatefulWidget {
  final String initialCategory;

  const LegalRightsScreen({
    super.key,
    this.initialCategory = 'Fundamental',
  });

  @override
  State<LegalRightsScreen> createState() => _LegalRightsScreenState();
}

class _LegalRightsScreenState extends State<LegalRightsScreen> {
  late String _selectedCategory;

  static const List<String> _categories = [
    'Fundamental',
    'Women',
    'Children',
    'Consumer',
  ];

  static const List<LegalRight> _rights = [
    LegalRight(
      category: 'Fundamental',
      title: 'Right to Equality (Articles 14–18)',
      explanation:
          'Every citizen is equal before the law. The State cannot discriminate on grounds of religion, race, caste, sex, or place of birth.',
      example:
          'Equal access to public places, government jobs, and equal legal protection for everyone.',
      lawReference: 'Constitution of India – Articles 14 to 18',
      icon: Icons.balance_rounded,
    ),
    LegalRight(
      category: 'Fundamental',
      title: 'Right to Freedom (Articles 19–22)',
      explanation:
          'Guarantees freedom of speech and expression, peaceful assembly, movement, and protection against arbitrary arrest.',
      example:
          'An arrested person has the right to know the grounds of arrest and consult a lawyer.',
      lawReference: 'Constitution of India – Articles 19 to 22',
      icon: Icons.record_voice_over_rounded,
    ),
    LegalRight(
      category: 'Women',
      title: 'Protection from Workplace Harassment',
      explanation:
          'Every woman has the right to a safe, harassment-free workplace with an Internal Complaints Committee (ICC) for redressal.',
      example:
          'An employee can file a confidential complaint with the ICC within 3 months of an incident.',
      lawReference: 'POSH Act, 2013',
      icon: Icons.work_outline_rounded,
    ),
    LegalRight(
      category: 'Women',
      title: 'Protection Against Domestic Violence',
      explanation:
          'Protects women from physical, emotional, verbal, sexual, or economic abuse within a domestic relationship.',
      example:
          'A woman can seek protection orders, residence rights, and maintenance through a Magistrate.',
      lawReference: 'Protection of Women from Domestic Violence Act, 2005',
      icon: Icons.shield_outlined,
    ),
    LegalRight(
      category: 'Children',
      title: 'Right to Free & Compulsory Education',
      explanation:
          'Every child aged 6 to 14 years has the fundamental right to free and compulsory elementary education.',
      example:
          'No child can be denied admission or expelled from elementary school.',
      lawReference: 'Right to Education (RTE) Act, 2009 & Article 21A',
      icon: Icons.school_outlined,
    ),
    LegalRight(
      category: 'Children',
      title: 'Protection Against Child Labour & Abuse',
      explanation:
          'Children under 14 are prohibited from employment, and minors are protected from all forms of sexual offences.',
      example:
          'Employing a child in hazardous work is a punishable offence; report via Childline 1098.',
      lawReference: 'Child Labour Act & POCSO Act, 2012',
      icon: Icons.child_care_rounded,
    ),
    LegalRight(
      category: 'Consumer',
      title: 'Right to Safety & Information',
      explanation:
          'Consumers have the right to be protected against hazardous goods and to receive accurate details on quality, price, and expiry.',
      example:
          'Every packaged product must display MRP, manufacturing date, and ingredients.',
      lawReference: 'Consumer Protection Act, 2019',
      icon: Icons.verified_user_outlined,
    ),
    LegalRight(
      category: 'Consumer',
      title: 'Right to Redressal',
      explanation:
          'Consumers can file complaints against defective products, deficient services, or unfair trade practices.',
      example:
          'You can file an online complaint on the National Consumer Helpline (1915) or e-Daakhil portal.',
      lawReference: 'Consumer Protection Act, 2019',
      icon: Icons.shopping_bag_outlined,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = _categories.contains(widget.initialCategory)
        ? widget.initialCategory
        : 'Fundamental';
  }

  @override
  Widget build(BuildContext context) {
    final filtered =
        _rights.where((r) => r.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Rights'),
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
                  final right = filtered[index];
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
                                    right.icon,
                                    color: AppTheme.primaryBlue,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    right.title,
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
                              right.explanation,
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
                                    Icons.lightbulb_outline_rounded,
                                    size: 18,
                                    color: AppTheme.primaryBlue,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Example: ${right.example}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AppTheme.textMuted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Law: ${right.lawReference}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primaryBlue,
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
