import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';

class LearnScreen extends StatefulWidget {
  const LearnScreen({super.key});

  @override
  State<LearnScreen> createState() => _LearnScreenState();
}

class _LearnScreenState extends State<LearnScreen> {
  String _selectedTab = 'Articles';

  static const List<String> _tabs = ['Articles', 'FAQs', 'Gov Resources'];

  static const List<({String title, String summary, String readTime, IconData icon})>
      _articles = [
    (
      title: 'How to File an FIR & Zero FIR',
      summary:
          'A First Information Report (FIR) can be filed at any police station regardless of jurisdiction (Zero FIR) for cognizable offences. Always ask for a free copy.',
      readTime: '3 min read',
      icon: Icons.description_outlined,
    ),
    (
      title: 'Free Legal Aid Under NALSA',
      summary:
          'Women, children, SC/ST members, industrial workers, and persons with annual income below the state threshold are entitled to free legal representation.',
      readTime: '4 min read',
      icon: Icons.balance_rounded,
    ),
    (
      title: 'Digital Documents via DigiLocker',
      summary:
          'Driving Licence, Vehicle RC, and Insurance stored in DigiLocker or mParivahan are legally equivalent to physical originals across India.',
      readTime: '2 min read',
      icon: Icons.badge_outlined,
    ),
  ];

  static const List<({String question, String answer})> _faqs = [
    (
      question: 'Can police refuse to register an FIR?',
      answer:
          'No. For cognizable offences, police are legally bound to register an FIR. If refused, you can approach the Superintendent of Police or file a complaint before a Magistrate.',
    ),
    (
      question: 'Are digital traffic documents valid during checks?',
      answer:
          'Yes. Under the Motor Vehicles Act, electronic copies of RC, Driving Licence, and Insurance in DigiLocker or mParivahan are valid.',
    ),
    (
      question: 'Where do I report online financial fraud?',
      answer:
          'Call 1930 immediately or report at cybercrime.gov.in to freeze fraudulent transactions.',
    ),
    (
      question: 'Is there a fee to file a consumer complaint?',
      answer:
          'Complaints up to ₹5 lakh have zero filing fee at the District Consumer Commission.',
    ),
  ];

  static const List<({String name, String detail, String contact, IconData icon})>
      _govResources = [
    (
      name: 'National Legal Services Authority (NALSA)',
      detail: 'Free legal aid, Lok Adalats, and legal awareness.',
      contact: 'nalsa.gov.in • Helpline: 15100',
      icon: Icons.account_balance_outlined,
    ),
    (
      name: 'National Cyber Crime Reporting Portal',
      detail: 'Report online fraud, cyberbullying, and digital crimes.',
      contact: 'cybercrime.gov.in • Helpline: 1930',
      icon: Icons.security_rounded,
    ),
    (
      name: 'National Consumer Helpline',
      detail: 'Consumer grievances and e-Daakhil online filing.',
      contact: 'consumerhelpline.gov.in • Helpline: 1915',
      icon: Icons.shopping_bag_outlined,
    ),
    (
      name: 'Parivahan Sewa',
      detail: 'Driving licence, RC, e-Challan, and traffic services.',
      contact: 'parivahan.gov.in',
      icon: Icons.directions_car_outlined,
    ),
    (
      name: 'India Code',
      detail: 'Official repository of all Central and State Acts.',
      contact: 'indiacode.nic.in',
      icon: Icons.menu_book_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            SizedBox(
              height: 42,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _tabs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final tab = _tabs[index];
                  final isSelected = _selectedTab == tab;
                  return ChoiceChip(
                    label: Text(tab),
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
                    onSelected: (_) => setState(() => _selectedTab = tab),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _buildTabContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    if (_selectedTab == 'Articles') {
      return ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _articles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final article = _articles[index];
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
                          child: Icon(article.icon, color: AppTheme.primaryBlue),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                article.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                article.readTime,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.primaryBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      article.summary,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppTheme.textDark,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

    if (_selectedTab == 'FAQs') {
      return ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: _faqs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final faq = _faqs[index];
          return FadeSlideTransition(
            delay: Duration(milliseconds: 60 * (index + 1)),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                leading: const Icon(
                  Icons.help_outline_rounded,
                  color: AppTheme.primaryBlue,
                ),
                title: Text(
                  faq.question,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                children: [
                  Text(
                    faq.answer,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppTheme.textMuted,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: _govResources.length,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        final res = _govResources[index];
        return FadeSlideTransition(
          delay: Duration(milliseconds: 60 * (index + 1)),
          child: Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(res.icon, color: AppTheme.primaryBlue),
              ),
              title: Text(
                res.name,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textDark,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      res.detail,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      res.contact,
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
          ),
        );
      },
    );
  }
}
