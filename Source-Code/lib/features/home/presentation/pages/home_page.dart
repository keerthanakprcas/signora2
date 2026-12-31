import 'package:flutter/material.dart';
import '../../../../core/theme/app_animations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../../widgets/rounded_info_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveLayout.gridColumns(context);
    final items = const [
      (
        icon: Icons.gavel_rounded,
        title: 'Know Your Rights',
        subtitle: 'Essential constitutional and everyday legal protections.',
      ),
      (
        icon: Icons.shield_outlined,
        title: 'Women & Workplace Safety',
        subtitle: 'POSH Act, domestic protection, and helpline resources.',
      ),
      (
        icon: Icons.description_outlined,
        title: 'Legal Aid & Filing',
        subtitle: 'Step-by-step guidance on FIRs, complaints, and free aid.',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Signora – Legal Awareness'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FadeSlideTransition(
                    child: Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppTheme.primaryBlue, AppTheme.secondaryBlue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              'assets/images/splash_logo.png',
                              width: 48,
                              height: 48,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Legal Awareness Made Simple',
                                  style: TextStyle(
                                    color: AppTheme.surfaceWhite,
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Clear, accessible legal information at your fingertips.',
                                  style: TextStyle(
                                    color: Color(0xFFE3F2FD),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      mainAxisExtent: 104,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return FadeSlideTransition(
                        delay: Duration(milliseconds: 90 * (index + 1)),
                        child: RoundedInfoCard(
                          icon: item.icon,
                          title: item.title,
                          subtitle: item.subtitle,
                          onTap: () {},
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
