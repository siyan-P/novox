import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          SizedBox(
            width: SizeConfig.screenWidth,
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return taskContainer();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget taskContainer() {
    return Container(
      width: SizeConfig.blockSizeHorizontal * 62,
      padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal * 5),
      margin: EdgeInsets.only(
        right: SizeConfig.blockSizeHorizontal * 1,
        left: SizeConfig.blockSizeHorizontal * 5,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        color: AppConfig.containerClr.withOpacity(0.7),
      ),
      child: Column(
        children: [
          CommonWidgets.verticalSpace(1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal * 4,
                  vertical: SizeConfig.blockSizeHorizontal * 2,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.0),
                  color: AppConfig.WhiteClr,
                ),
                child: Text(
                  '+2.5%',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Colors.red.shade300,
                  ),
                ),
              ),
            ],
          ),
          CommonWidgets.verticalSpace(2),
          Text(
            'Active Students',
            style: TextStyle(
              color: AppConfig.textBlackClr,
              fontWeight: FontWeight.bold,
              fontSize: AppConfig.newTextSize4,
            ),
          ),
          CommonWidgets.verticalSpace(2),
          Row(
            children: [
              const Icon(Icons.numbers),
              CommonWidgets.horizontalSpace(2),
              Text(
                '1250+',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 30,
                ),
              ),
            ],
          ),
          CommonWidgets.verticalSpace(1),
        ],
      ),
    );
  }
}
