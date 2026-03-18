import 'package:flutter/material.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';

class AuthenticationWidgets {
  AuthenticationWidgets._();

   //widget to display social authentication buttons
static  Widget socialAuthButton({required String title, required String iconImg}) {
    return Container(
      padding:const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
      width: SizeConfig.safeBlockHorizontal! * 38,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: Colors.grey.shade400)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            iconImg,
            height: 25,
          ),
          CommonWidgets.horizontalSpace(1),
          Text(
            title,
            style:const TextStyle(fontSize: 18, color: AppConfig.textSubBlackClr),
          )
        ],
      ),
    );
  }
}
