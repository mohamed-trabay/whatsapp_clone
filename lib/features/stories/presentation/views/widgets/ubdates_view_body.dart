import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/core/widgets/custom_appbar.dart';
import 'package:whatsapp_clone/core/widgets/custom_bottom_nav.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/chanal_list.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/channels_text.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/custom_Text.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/my_status_tile.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/ubdate_list.dart';

class UbdatesViewBody extends StatelessWidget {
  const UbdatesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBAr(
        title: 'Updates',
        icon: Icons.search_outlined,
        textStyle: AppStyles.regulartextStyle28,
      ),
      body: const CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(text: 'Status'),
                MyStatusTile(),
                CustomText(text: 'Recent updates'),
                SizedBox(height: 10),
              ],
            ),
          ),
          SliverToBoxAdapter(child: UbdateList()),
          SliverToBoxAdapter(
            child: Column(children: [ChannelsText(), ChannelsList()]),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
