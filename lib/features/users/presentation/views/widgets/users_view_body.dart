import 'package:flutter/material.dart';
import 'package:fruits_hub_dashboard/core/utils/app_text_styles.dart';
import 'package:fruits_hub_dashboard/core/utils/widgets/content_container.dart';
import 'package:fruits_hub_dashboard/features/auth/domain/entites/user_entity.dart';
import 'package:fruits_hub_dashboard/features/users/presentation/views/widgets/users_table.dart';

class UsersViewBody extends StatelessWidget {
  const UsersViewBody({super.key, required this.users});
  final List<UserEntity> users;
  @override
  Widget build(BuildContext context) {
    final filteredUsers =
        users.where((user) => user.userName != 'admin').toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('العملاء', style: TextStyles.bold19),
        SizedBox(height: 10),
        Text('إدارة معلومات العملاء والعلاقات معهم',
            style: TextStyles.semiBold13.copyWith(color: Colors.black45)),
        SizedBox(height: 20),
        ContentContainer(
            width: MediaQuery.of(context).size.width * 0.45,
            child: UsersTable(users: filteredUsers)),
      ],
    );
  }
}
