import 'package:flutter/material.dart';

import '../styles/home_style.dart';

class HomeBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const HomeBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: HomeStyle.background,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 94,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // NAVIGATION BACKGROUND
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 78,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0D9488),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(28),
                      topRight: Radius.circular(28),
                    ),
                    border: Border(
                      top: BorderSide(color: Color(0x665EEAD4), width: 1),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x3F000000),
                        blurRadius: 25,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                ),
              ),

              // NAVIGATION MENU
              Positioned(
                left: 0,
                right: 0,
                bottom: 5,
                child: SizedBox(
                  height: 65,
                  child: Row(
                    children: [
                      _navItem(
                        index: 0,
                        icon: Icons.dashboard_rounded,
                        label: 'Dashboard',
                      ),
                      _navItem(
                        index: 1,
                        icon: Icons.inventory_2_rounded,
                        label: 'Barang',
                      ),

                      // SPACE FOR SCAN BUTTON
                      const Expanded(child: SizedBox()),

                      _navItem(
                        index: 3,
                        icon: Icons.people_alt_rounded,
                        label: 'Peminjam',
                      ),
                      _navItem(
                        index: 4,
                        icon: Icons.meeting_room_rounded,
                        label: 'Ruangan',
                      ),
                    ],
                  ),
                ),
              ),

              // SCAN BUTTON
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // OUTER WHITE CIRCLE
                      Container(
                        width: HomeStyle.scanButtonSize + 16,
                        height: HomeStyle.scanButtonSize + 16,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFCCFBF1),
                            width: 1,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x19000000),
                              blurRadius: 10,
                              offset: Offset(0, 8),
                            ),
                            BoxShadow(
                              color: Color(0x19000000),
                              blurRadius: 20,
                              offset: Offset(0, 12),
                            ),
                          ],
                        ),
                        child: Material(
                          color: const Color(0xFFF0FDFA),
                          shape: const CircleBorder(),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => onTap(2),
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFF0D9488),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x9914B8A6),
                                    blurRadius: 16,
                                  ),
                                ],
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.qr_code_scanner_rounded,
                                  color: Colors.white,
                                  size: 25,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 2),

                      // SCAN LABEL
                      const Text(
                        'Scan',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ACTIVE INDICATOR
              if (selectedIndex != 2)
                Positioned(
                  left: _indicatorPosition(context),
                  bottom: 0,
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xCC99F6E4),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ACTIVE INDICATOR POSITION
  double _indicatorPosition(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = screenWidth / 5;

    switch (selectedIndex) {
      case 0:
        return (itemWidth - 36) / 2;
      case 1:
        return itemWidth + (itemWidth - 36) / 2;
      case 3:
        return (itemWidth * 3) + (itemWidth - 36) / 2;
      case 4:
        return (itemWidth * 4) + (itemWidth - 36) / 2;
      default:
        return 0;
    }
  }

  // NAV ITEM
  Widget _navItem({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: 65,
          child: Padding(
            padding: const EdgeInsets.only(top: 13),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 21,
                  color: isSelected
                      ? const Color(0xFFFFFFFF)
                      : const Color(0xFFCCFBF1),
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HomeStyle.navigationLabel.copyWith(
                    color: isSelected
                        ? const Color(0xFFFFFFFF)
                        : const Color(0xFFCCFBF1),
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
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
