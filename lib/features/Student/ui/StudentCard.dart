import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';

class StudentCard extends StatelessWidget {
  StudentCard({super.key});
  TextStyle descriptionStyle = TextStyle(color: Colors.grey.shade500);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeHorizontal * 0.5,
        horizontal: SizeConfig.blockSizeHorizontal * 3,
      ),
      padding: EdgeInsets.symmetric(
        vertical: SizeConfig.blockSizeHorizontal * 2,
        horizontal: SizeConfig.blockSizeHorizontal * 2,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal * 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.0),
              color: Colors.blue.shade100,
            ),
            child: const Icon(
              Icons.person,
              size: 30,
              color: AppConfig.primaryAppClr,
            ),
          ),
          CommonWidgets.horizontalSpace(2),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Octavia emil',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              CommonWidgets.verticalSpace(0.5),
              Text('Flutter Dev - FY2025-26', style: descriptionStyle),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Inactive',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              CommonWidgets.verticalSpace(0.5),
              Text('#ST-U12', style: descriptionStyle),
            ],
          ),
        ],
      ),
    );
  }
}
