import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../widgets/rounded_info_card.dart';
import 'legal_rights_screen.dart';
import 'safety_tips_screen.dart';
import 'traffic_rules_screen.dart';

class _SearchItem {
  final String type;
  final String title;
  final String subtitle;
  final IconData icon;

  const _SearchItem({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _selectedType = 'All';

  static const List<String> _types = [
    'All',
    'Traffic Signs',
    'Legal Rights',
    'Traffic Rules',
    'Safety Tips',
  ];

  static const List<_SearchItem> _allItems = [
    // Traffic Signs
    _SearchItem(
      type: 'Traffic Signs',
      title: 'Stop Sign (Mandatory)',
      subtitle: 'Octagonal red sign requiring a complete stop before proceeding.',
      icon: Icons.pan_tool_rounded,
    ),
    _SearchItem(
      type: 'Traffic Signs',
      title: 'No Entry Sign (Mandatory)',
      subtitle: 'Indicates entry is prohibited for all vehicles in that direction.',
      icon: Icons.do_not_disturb_on_rounded,
    ),
    _SearchItem(
      type: 'Traffic Signs',
      title: 'School Ahead (Cautionary)',
      subtitle: 'Triangular warning sign to slow down near a school zone.',
      icon: Icons.school_outlined,
    ),
    _SearchItem(
      type: 'Traffic Signs',
      title: 'Hospital Ahead (Informatory)',
      subtitle: 'Blue rectangular sign indicating a nearby hospital; no honking.',
      icon: Icons.local_hospital_outlined,
    ),
    // Traffic Rules
    _SearchItem(
      type: 'Traffic Rules',
      title: 'Helmet & Seatbelt Mandatory',
      subtitle: 'BIS-certified helmets for two-wheelers and seatbelts in cars.',
      icon: Icons.sports_motorsports_rounded,
    ),
    _SearchItem(
      type: 'Traffic Rules',
      title: 'Obey Speed Limits',
      subtitle: 'Stay within posted speed limits under Section 112.',
      icon: Icons.speed_rounded,
    ),
    _SearchItem(
      type: 'Traffic Rules',
      title: 'No Drunk Driving',
      subtitle: 'Driving with BAC above 30 mg/100 ml is punishable under Section 185.',
      icon: Icons.no_drinks_rounded,
    ),
    // Legal Rights
    _SearchItem(
      type: 'Legal Rights',
      title: 'Right to Equality (Articles 14–18)',
      subtitle: 'Equal protection before the law without discrimination.',
      icon: Icons.balance_rounded,
    ),
    _SearchItem(
      type: 'Legal Rights',
      title: 'Workplace Safety (POSH Act)',
      subtitle: 'Right to a safe workplace and Internal Complaints Committee.',
      icon: Icons.work_outline_rounded,
    ),
    _SearchItem(
      type: 'Legal Rights',
      title: 'Right to Education (RTE Act)',
      subtitle: 'Free and compulsory elementary education for children aged 6–14.',
      icon: Icons.menu_book_rounded,
    ),
    _SearchItem(
      type: 'Legal Rights',
      title: 'Consumer Right to Redressal',
      subtitle: 'File complaints for defective goods or deficient services.',
      icon: Icons.shopping_bag_outlined,
    ),
    // Safety Tips
    _SearchItem(
      type: 'Safety Tips',
      title: 'Wear Reflective Gear at Night',
      subtitle: 'Road safety tip for better visibility after dark.',
      icon: Icons.directions_car_outlined,
    ),
    _SearchItem(
      type: 'Safety Tips',
      title: 'Share Live Location During Travel',
      subtitle: 'Personal safety tip when travelling late.',
      icon: Icons.location_on_outlined,
    ),
    _SearchItem(
      type: 'Safety Tips',
      title: 'Never Share OTPs or Bank PINs',
      subtitle: 'Cyber safety tip; report fraud on 1930 or cybercrime.gov.in.',
      icon: Icons.lock_outline_rounded,
    ),
    _SearchItem(
      type: 'Safety Tips',
      title: 'Unified Emergency Number (112)',
      subtitle: 'Emergency safety tip for Police, Fire, and Ambulance.',
      icon: Icons.emergency_outlined,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchItem> get _filteredItems {
    final query = _controller.text.trim().toLowerCase();
    return _allItems.where((item) {
      final matchesType = _selectedType == 'All' || item.type == _selectedType;
      final matchesQuery = query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.type.toLowerCase().contains(query);
      return matchesType && matchesQuery;
    }).toList();
  }

  void _onItemTap(_SearchItem item) {
    if (item.type == 'Traffic Rules') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const TrafficRulesScreen()),
      );
    } else if (item.type == 'Legal Rights') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const LegalRightsScreen()),
      );
    } else if (item.type == 'Safety Tips') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const SafetyTipsScreen()),
      );
    } else {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(item.title),
          content: Text(item.subtitle),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _filteredItems;

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
              child: TextField(
                controller: _controller,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search signs, rights, rules, or safety tips...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded),
                          onPressed: () {
                            _controller.clear();
                            setState(() {});
                          },
                        )
                      : null,
                ),
              ),
            ),
            SizedBox(
              height: 42,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: _types.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final type = _types[index];
                  final isSelected = _selectedType == type;
                  return ChoiceChip(
                    label: Text(type),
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
                    onSelected: (_) => setState(() => _selectedType = type),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        'No matching results found.',
                        style: TextStyle(color: AppTheme.textMuted),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(20),
                      itemCount: results.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = results[index];
                        return FadeSlideTransition(
                          delay: Duration(milliseconds: 40 * (index + 1)),
                          child: RoundedInfoCard(
                            icon: item.icon,
                            title: item.title,
                            subtitle: '${item.type} • ${item.subtitle}',
                            onTap: () => _onItemTap(item),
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
