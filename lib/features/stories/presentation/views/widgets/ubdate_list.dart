import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:whatsapp_clone/core/utils/app_router.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/ubdate_cubit/ubdate_cubit.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/update_item.dart';

class UbdateList extends StatelessWidget {
  const UbdateList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UbdateCubit, UbdateState>(
      builder: (context, state) {
        if (state is UpdatesSuccess) {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: state.recent.length,
            itemBuilder: (context, index) {
              return UpdateItem(
                status: state.recent[index],
                onTap: () {
                  GoRouter.of(context).push(AppRouter.kstoryView);
                },
              );
            },
          );
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
