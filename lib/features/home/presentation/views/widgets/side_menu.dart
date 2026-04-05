import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_colors.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/widgets/build_menu_item.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/widgets/sign_out_button.dart';

class SideMenu extends StatefulWidget {
  const SideMenu({super.key, required this.onItemTapped});

  final ValueChanged<int> onItemTapped;
  @override
  State<SideMenu> createState() => _SideMenuState();
}

class _SideMenuState extends State<SideMenu> {
  bool isExpanded = true;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: isExpanded
          ? const Duration(milliseconds: 50)
          : const Duration(milliseconds: 300),
      clipBehavior: Clip.hardEdge,
      width: isExpanded ? 220 : 70,
      decoration: BoxDecoration(
          color: Colors.grey.shade50,
          border: Border(
            left: BorderSide(
              color: Colors.grey.shade200,
              width: 1,
            ),
          )),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // زر الفتح والقفل
            Row(
              mainAxisAlignment:
                  isExpanded ? MainAxisAlignment.end : MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(isExpanded ? Icons.arrow_back_ios : Icons.menu,
                      color: AppColors.primaryColor),
                  onPressed: () {
                    setState(() {
                      isExpanded = !isExpanded;
                    });
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),
            isExpanded
                ? Text('لوحة التحكم الإدارية',
                    style: TextStyles.regular16.copyWith(color: Colors.black45))
                : SizedBox(),
            const SizedBox(height: 10),

            BuildMenuItem(
              icon: Icons.dashboard,
              title: "لوحة التحكم",
              index: 0,
              isExpanded: isExpanded,
              selectedIndex: selectedIndex,
              onItemTapped: (index) {
                selectedIndex = index;
                widget.onItemTapped(index);
              },
            ),
            BuildMenuItem(
              icon: Icons.shopping_cart,
              title: "الطلبات",
              isExpanded: isExpanded,
              selectedIndex: selectedIndex,
              index: 1,
              onItemTapped: (index) {
                selectedIndex = index;
                widget.onItemTapped(index);
              },
            ),
            BuildMenuItem(
              icon: Icons.inventory,
              title: "المنتجات",
              isExpanded: isExpanded,
              selectedIndex: selectedIndex,
              index: 2,
              onItemTapped: (index) {
                selectedIndex = index;
                widget.onItemTapped(index);
              },
            ),
            BuildMenuItem(
              icon: Icons.analytics,
              title: "التحليلات",
              isExpanded: isExpanded,
              selectedIndex: selectedIndex,
              index: 3,
              onItemTapped: (index) {
                selectedIndex = index;
                widget.onItemTapped(index);
              },
            ),
            BuildMenuItem(
              icon: Icons.person,
              title: "العملاء",
              isExpanded: isExpanded,
              selectedIndex: selectedIndex,
              index: 4,
              onItemTapped: (index) {
                selectedIndex = index;
                widget.onItemTapped(index);
              },
            ),
            Spacer(),
            SignOutButton(isExpanded: isExpanded),
          ],
        ),
      ),
    );
  }
}

// Widget getSelectedPage(
//     {required int selectedIndex, required BuildContext context}) {
//   switch (selectedIndex) {
//     case 0:
//       return const DashboardView();
//     case 1:
//       return OrdersView();
//     case 2:
//       return ProductsView();
//     case 3:
//       return const AnalyticsView();
//     case 4:
//       return const UsersView();
//     default:
//       return const SizedBox();
//   }
// }
