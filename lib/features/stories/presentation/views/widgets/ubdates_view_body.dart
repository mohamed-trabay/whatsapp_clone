import 'package:flutter/material.dart';
import 'package:whatsapp_clone/core/styles/app_styles.dart';
import 'package:whatsapp_clone/core/widgets/custom_appbar.dart';
import 'package:whatsapp_clone/core/widgets/custom_bottom_nav.dart';

class UbdatesViewBody extends StatelessWidget {
  const UbdatesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBAr(
        title: 'Updates',
        icon: Icons.search_outlined,
        textStyle: AppStyles.textStyle28R,
      ),
      bottomNavigationBar: const AppBottomNavigationBar(),
    );
  }
}
