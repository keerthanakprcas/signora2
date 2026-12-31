import 'package:flutter/material.dart';
import '../../../../core/theme/app_animations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../providers/bookmark_provider.dart';
import '../../../../screens/emergency_screen.dart';
import '../../../../screens/legal_rights_screen.dart';
import '../../../../screens/notifications_screen.dart';
import '../../../../screens/quiz_screen.dart';
import '../../../../screens/safety_tips_screen.dart';
import '../../../../screens/traffic_rules_screen.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../../widgets/rounded_info_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  static const List<({String label, IconData icon})> _categories = [
    (label: 'All', icon: Icons.apps_rounded),
    (label: 'Rights', icon: Icons.gavel_rounded),
    (label: 'Safety', icon: Icons.shield_outlined),
    (label: 'Workplace', icon: Icons.work_outline_rounded),
    (label: 'Cyber', icon: Icons.security_rounded),
    (label: 'Consumer', icon: Icons.shopping_bag_outlined),
  ];

  static const List<({IconData icon, String title, String subtitle, String category})> _guides = [
    (
      icon: Icons.gavel_rounded,
      title: 'Know Your Rights',
      subtitle: 'Essential constitutional and everyday legal protections.',
      category: 'Rights',
    ),
    (
      icon: Icons.shield_outlined,
      title: 'Women & Workplace Safety',
      subtitle: 'POSH Act, domestic protection, and helpline resources.',
      category: 'Safety',
    ),
    (
      icon: Icons.description_outlined,
      title: 'Legal Aid & Filing',
      subtitle: 'Step-by-step guidance on FIRs, complaints, and free aid.',
      category: 'Rights',
    ),
    (
      icon: Icons.work_outline_rounded,
      title: 'Fair Pay & Labor Laws',
      subtitle: 'Minimum wage, leave entitlements, and contract rights.',
      category: 'Workplace',
    ),
    (
      icon: Icons.security_rounded,
      title: 'Cyberbullying & Privacy',
      subtitle: 'Reporting online harassment, fraud, and data misuse.',
      category: 'Cyber',
    ),
    (
      icon: Icons.shopping_bag_outlined,
      title: 'Consumer Protection',
      subtitle: 'Filing claims for defective goods and unfair practices.',
      category: 'Consumer',
    ),
    (
      icon: Icons.traffic_rounded,
      title: 'Indian Traffic Rules',
      subtitle: 'Road rules, examples, penalties, and safety tips.',
      category: 'Safety',
    ),
    (
      icon: Icons.health_and_safety_outlined,
      title: 'Safety Tips',
      subtitle: 'Road, personal, cyber, and emergency safety guides.',
      category: 'Safety',
    ),
    (
      icon: Icons.quiz_outlined,
      title: 'Legal & Safety Quiz',
      subtitle: 'Test your knowledge of Indian laws and traffic rules.',
      category: 'Rights',
    ),
    (
      icon: Icons.emergency_outlined,
      title: 'Emergency Assistance',
      subtitle: 'Important helpline numbers and step-by-step guidance.',
      category: 'Safety',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<({IconData icon, String title, String subtitle, String category})> get _filteredGuides {
    final query = _searchController.text.trim().toLowerCase();
    return _guides.where((g) {
      final matchesCategory = _selectedCategory == 'All' || g.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          g.title.toLowerCase().contains(query) ||
          g.subtitle.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveLayout.gridColumns(context);
    final guides = _filteredGuides;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Signora – Legal Awareness'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
          ),
        ],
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
                              width: 52,
                              height: 52,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Welcome to Signora',
                                  style: TextStyle(
                                    color: AppTheme.surfaceWhite,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Clear, accessible legal awareness at your fingertips.',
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
                  const SizedBox(height: 18),
                  FadeSlideTransition(
                    delay: const Duration(milliseconds: 60),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search rights, laws, or legal topics...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Legal Awareness Categories',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        final isSelected = _selectedCategory == cat.label;
                        return ChoiceChip(
                          avatar: Icon(
                            cat.icon,
                            size: 18,
                            color: isSelected
                                ? AppTheme.surfaceWhite
                                : AppTheme.primaryBlue,
                          ),
                          label: Text(cat.label),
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
                          onSelected: (_) {
                            setState(() => _selectedCategory = cat.label);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Featured Guides',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (guides.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          'No matching legal guides found.',
                          style: TextStyle(color: AppTheme.textMuted),
                        ),
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 104,
                      ),
                      itemCount: guides.length,
                      itemBuilder: (context, index) {
                        final item = guides[index];
                        final bookmarks = BookmarkProvider.instance;
                        return ListenableBuilder(
                          listenable: bookmarks,
                          builder: (context, _) {
                            final saved = bookmarks.isBookmarked(item.title);
                            return FadeSlideTransition(
                              delay: Duration(milliseconds: 70 * (index + 1)),
                              child: RoundedInfoCard(
                                icon: item.icon,
                                title: item.title,
                                subtitle: item.subtitle,
                                trailing: IconButton(
                                  icon: Icon(
                                    saved
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    color: AppTheme.primaryBlue,
                                  ),
                                  onPressed: () {
                                    bookmarks.toggleBookmark(
                                      BookmarkItem(
                                        id: item.title,
                                        title: item.title,
                                        subtitle: item.subtitle,
                                        category: item.category,
                                        icon: item.icon,
                                      ),
                                    );
                                  },
                                ),
                                onTap: () {
                                  if (item.title == 'Indian Traffic Rules') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const TrafficRulesScreen(),
                                      ),
                                    );
                                  } else if (item.title == 'Know Your Rights') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const LegalRightsScreen(
                                          initialCategory: 'Fundamental',
                                        ),
                                      ),
                                    );
                                  } else if (item.title == 'Women & Workplace Safety') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const LegalRightsScreen(
                                          initialCategory: 'Women',
                                        ),
                                      ),
                                    );
                                  } else if (item.title == 'Consumer Protection') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const LegalRightsScreen(
                                          initialCategory: 'Consumer',
                                        ),
                                      ),
                                    );
                                  } else if (item.title == 'Cyberbullying & Privacy') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const SafetyTipsScreen(
                                          initialCategory: 'Cyber',
                                        ),
                                      ),
                                    );
                                  } else if (item.title == 'Safety Tips') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const SafetyTipsScreen(
                                          initialCategory: 'Road',
                                        ),
                                      ),
                                    );
                                  } else if (item.title == 'Legal & Safety Quiz') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const QuizScreen(),
                                      ),
                                    );
                                  } else if (item.title == 'Emergency Assistance') {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => const EmergencyScreen(),
                                      ),
                                    );
                                  }
                                },
                              ),
                            );
                          },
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
