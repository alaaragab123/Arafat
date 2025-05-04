// ignore: file_names
// ignore_for_file: file_names

import 'package:flutter/material.dart';

class ContainerComponent extends StatelessWidget {
  final child;
  final bool isGrid;
  final bool shadow;
  final color;
  final double border;

  const ContainerComponent(
      {Key? key, this.child,
        this.isGrid = true,
        this.shadow = true,
        this.color = Colors.transparent,
        this.border = 10}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(

      child: child,
    );
  }
}