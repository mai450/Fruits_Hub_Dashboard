import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';

class SearchTextFieldButton extends StatelessWidget {
  const SearchTextFieldButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigator.pushNamed(context, SearchView.routeName);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        width: MediaQuery.sizeOf(context).width * 0.3,
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SizedBox(
                width: 20,
                child: Center(
                  child: Icon(
                    Icons.search,
                    color: Color(0xff979899),
                    size: 20,
                  ),
                )),
            SizedBox(width: 8),
            Text('البحث عن المنتجات ,الطلبات ,العملاء...',
                style: TextStyles.regular13.copyWith(color: Color(0xff979899))),
          ],
        ),
      ),
    );
  }
}
