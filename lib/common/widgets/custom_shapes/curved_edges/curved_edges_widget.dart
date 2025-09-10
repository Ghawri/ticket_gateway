import 'package:flutter/material.dart';
import 'package:ticket_gateway/common/widgets/custom_shapes/curved_edges/curved_edges.dart';
import 'package:ticket_gateway/utils/constants/colors.dart';


class TCurvedEdgesWidget extends StatelessWidget {
  const TCurvedEdgesWidget({super.key, this.child});

  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TCustomCurvedEdges(),
      child: Container(
        color: TColors.primary,
        padding: EdgeInsets.all(0),
        child: child,
      ),
    );
  }
}
