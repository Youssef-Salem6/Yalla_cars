import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../widgets/chat_context_card.dart';

class ChatRoomPage extends StatelessWidget {
  final String roomId;

  const ChatRoomPage({super.key, required this.roomId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${AppStrings.chatTitle.tr()} • $roomId')),
      body: Column(
        children: [
          const ChatContextCard(
            title: 'Kia Sportage 2024 • GT Line',
            subtitle: 'New Cairo Showroom',
            priceLabel: '2,150,000 EGP',
          ),
          const Expanded(
            child: Center(
              child: Text('Realtime WebSocket messaging connected'),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: AppStrings.typeMessage.tr(),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  CircleAvatar(
                    radius: 24.r,
                    backgroundColor: AppColors.accentGold,
                    child: IconButton(
                      icon: const Icon(
                        Icons.send_rounded,
                        color: AppColors.primaryNavy,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

