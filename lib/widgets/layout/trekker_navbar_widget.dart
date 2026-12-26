import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class TrekkerNavbarWidget extends StatelessWidget {
  const TrekkerNavbarWidget({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.of(context).padding.bottom;

    return SafeArea(
      top: false,
      bottom: false,
      child: Container(
        // Sits close to the bottom edge, but stays above the tall
        // back/home/recents buttons some Android phones have
        margin: EdgeInsets.fromLTRB(
          16,
          0,
          16,
          bottomInset > 40 ? bottomInset : 14,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 20,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          // Blurs whatever is behind the bar, for the glass look
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              padding: const EdgeInsets.all(5),
              color: Colors.white.withValues(alpha: 0.7),
              child: Row(
                children: [
                  _NavItem(
                    icon: Icons.home,
                    label: 'Home',
                    selected: currentIndex == 0,
                    onTap: () => onDestinationSelected(0),
                  ),
                  _NavItem(
                    icon: Icons.map,
                    label: 'My Trips',
                    selected: currentIndex == 1,
                    onTap: () => onDestinationSelected(1),
                  ),
                  _NavItem(
                    icon: Icons.add_circle,
                    label: 'Add Plan',
                    selected: currentIndex == 2,
                    onTap: () => onDestinationSelected(2),
                  ),
                  _NavItem(
                    icon: Icons.chat_bubble,
                    label: 'Chat',
                    selected: currentIndex == 3,
                    onTap: () => onDestinationSelected(3),
                  ),
                  _NavItem(
                    icon: Icons.person,
                    label: 'Profile',
                    selected: currentIndex == 4,
                    onTap: () => onDestinationSelected(4),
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

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color primary = Theme.of(context).colorScheme.primary;
    final Color color = selected ? primary : Colors.grey.shade800;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: GestureDetector(
          onTap: onTap,
          // Makes the whole item tappable, not just the icon and text
          behavior: HitTestBehavior.opaque,
          // Highlight behind both the icon and the label
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            decoration: BoxDecoration(
              color: selected
                  ? primary.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(35),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 24, color: color),
                const SizedBox(height: 2),
                // Shrinks the label if it does not fit
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
