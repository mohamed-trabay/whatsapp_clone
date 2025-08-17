import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:whatsapp_clone/features/home/presentation/views/widgets/filter_item.dart';

class FilterListView extends StatelessWidget {
  const FilterListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> filters = [
      'All',
      'Unread',
      'Favorites',
      'Groups',
      'Work',
      '+',
    ];

    return SizedBox(
      height: 33.w,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(left: 20.0),
            child: FilterItem(text: filters[index]),
          );
        },
      ),
    );
  }
}
