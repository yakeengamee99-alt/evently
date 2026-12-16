import 'package:flutter/material.dart';

extension WidegetExtenion on num {
  Widget get verticalSpacing => SizedBox(height: this.toDouble());
  Widget get horizontalSpacing => SizedBox(width: this.toDouble());
}

extension paddingExtension on Widget {
  Widget paddingAll(double padding) =>
      Padding(padding: EdgeInsets.all(padding), child: this);
  Widget paddingHorizontal(double padding) => Padding(
    padding: EdgeInsets.symmetric(horizontal: padding),
    child: this,
  );
}
