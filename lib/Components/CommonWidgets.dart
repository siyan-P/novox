import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../Configurations/AppConfig.dart';
import '../Configurations/SizeConfg.dart';

class CommonWidgets {
  CommonWidgets._();
  static Widget horizontalSpace(double width) {
    return SizedBox(width: SizeConfig.safeBlockHorizontal! * width);
  }

  static Widget verticalSpace(double height) {
    return SizedBox(height: SizeConfig.safeBlockVertical! * height);
  }

  //loading widget
  static Widget loadingCircle() {
    return SpinKitFadingCircle(
      itemBuilder: (BuildContext context, int index) {
        return DecoratedBox(
          decoration: BoxDecoration(
            color: index.isEven ? AppConfig.primaryAppClr : Colors.pink,
          ),
        );
      },
    );
  }
}
