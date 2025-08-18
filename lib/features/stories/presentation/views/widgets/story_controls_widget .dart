import 'package:flutter/material.dart';

class StoryControlsWidget extends StatelessWidget {
  final VoidCallback onTapLeft;
  final VoidCallback onTapRight;

  const StoryControlsWidget({
    super.key,
    required this.onTapLeft,
    required this.onTapRight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onTapLeft,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.transparent,
              child: const SizedBox(),
            ),
          ),
        ),

        Expanded(
          child: GestureDetector(
            onTap: onTapRight,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: double.infinity,
              width: double.infinity,
              color: Colors.transparent,
              child: const SizedBox(),
            ),
          ),
        ),
      ],
    );
  }
}
