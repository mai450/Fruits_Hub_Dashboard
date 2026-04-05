import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/features/analytics/presentation/views/analytics_view.dart';
import 'package:fruits_hub_dashboard/features/dashboard/presentation/views/dashboard_view.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/widgets/search_text_field_button.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/widgets/side_menu.dart';
import 'package:fruits_hub_dashboard/features/orders/presentation/views/orders_view.dart';
import 'package:fruits_hub_dashboard/features/products/presentation/views/products_view.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/users_view.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const DashboardView(),
    OrdersView(),
    ProductsView(),
    const AnalyticsView(),
    const UsersView(),
  ];
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      IntrinsicWidth(
        child: SideMenu(
          onItemTapped: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
        ),
      ),
      // SizedBox(
      //   width: 20,
      // ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchTextFieldButton(),
              const SizedBox(
                height: 30,
              ),
              Expanded(
                child:
                    // getSelectedPage(
                    //     selectedIndex: selectedIndex, context: context)
                    IndexedStack(
                  index: selectedIndex,
                  children: pages,
                ),
              ),
            ],
          ),
        ),
      ),
    ]);
  }
}
