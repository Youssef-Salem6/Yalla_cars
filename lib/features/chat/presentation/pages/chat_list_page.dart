import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/text_styles.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.chatTitle.tr())),
      body: ListView.separated(
        padding: EdgeInsets.all(16.w),
        itemCount: 2,
        separatorBuilder: (_, _) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final roomId = 'room-${index + 1}';
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppColors.primaryNavy,
                child: const Icon(Icons.person, color: AppColors.accentGold),
              ),
              title: Text('Auto Center Cairo #$roomId', style: AppTextStyles.titleMedium),
              subtitle: const Text('Is the spare part available today?'),
              onTap: () => context.push(RouteNames.chatRoomPath(roomId)),
            ),
          );
        },
      ),
    );
  }
}

