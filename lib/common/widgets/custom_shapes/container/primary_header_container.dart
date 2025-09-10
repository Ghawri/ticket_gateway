// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/custom_shapes/container/circular_container.dart';
import 'package:ticket_gateway/common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';


class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({
    super.key, required this.child,
  });


  final Widget child;
  @override
  Widget build(BuildContext context) {
    return TCurvedEdgesWidget(
      child: SizedBox(
        height: 290,
        child: Stack(
          children: [
            Positioned(
              top: -150,
              right: -250,
              child: TCircularContainer(
                backgrondColor: TColors.white.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 100,
              right: -300,
              child: TCircularContainer(
                backgrondColor: TColors.white.withOpacity(0.1),
              ),

            ),
            child,
          ],
         
        ),
      ),
    );
  }
}
