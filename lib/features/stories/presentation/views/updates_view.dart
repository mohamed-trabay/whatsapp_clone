import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:whatsapp_clone/features/stories/presentation/manger/ubdate_cubit/ubdate_cubit.dart';
import 'package:whatsapp_clone/features/stories/presentation/views/widgets/ubdates_view_body.dart';

class UpdatesView extends StatelessWidget {
  const UpdatesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UbdateCubit()..loadUpdates(),
      child: const Scaffold(body: UbdatesViewBody()),
    );
  }
}
