import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/entites/user_entity.dart';

class UsersTable extends StatefulWidget {
  final List<UserEntity> users;
  const UsersTable({super.key, required this.users});

  @override
  State<UsersTable> createState() => _UsersTableState();
}

class _UsersTableState extends State<UsersTable> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('جميع العملاء', style: TextStyles.semiBold13),
              SizedBox(height: 10),
              DataTable(
                columns: const [
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown, child: Text('العدد')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('اسم العميل')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('البريد الالكتروني')))),
                  DataColumn(
                      label: Flexible(
                          child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('رقم التليفون')))),
                ],
                rows: widget.users.map((user) {
                  return DataRow(cells: [
                    DataCell(Text((widget.users.indexOf(
                              user,
                            ) +
                            1)
                        .toString())),
                    DataCell(Text(user.userName.toString())),
                    DataCell(
                      Text(user.email),
                    ),
                    DataCell(
                      Text(user.phoneNumber ?? 'admin'),
                    ),
                  ]);
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
