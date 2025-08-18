import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/core/widgets/custom_appbar.dart';
import 'package:whatsapp_clone/core/widgets/custom_bottom_nav.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/chat_list_view.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/custom_textfield.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/filter_list_view.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBAr(
        title: 'WhatsApp',
        icon: Icons.photo_camera_outlined,
        textStyle: AppStyles.boldTextStyle28(context),
      ),
      body: const CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                CustomTextfield(),
                SizedBox(height: 16.0),
                FilterListView(),
                SizedBox(height: 16),
              ],
            ),
          ),
          SliverToBoxAdapter(child: ChatListView()),
        ],
      ),

      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
