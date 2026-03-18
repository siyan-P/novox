import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:novox/features/Student/ui/StudentCard.dart';
import 'package:novox/features/home/ui/dashboard_card.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';
import '../bloc/home_bloc_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeBlocBloc homeBloc = HomeBlocBloc();

  @override
  void initState() {
    super.initState();
    homeBloc.add(HomeInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: SizeConfig.blockSizeVertical * 11,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              const CircleAvatar(radius: 25, child: Icon(Icons.person)),
              CommonWidgets.horizontalSpace(2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Good Morning!',
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  Text(
                    'Octavia',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: AppConfig.newTextSize2,
                      color: AppConfig.primaryAppClr,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: const Icon(Icons.search),
              ),
              CommonWidgets.horizontalSpace(3),
              Container(
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: const Icon(Icons.notifications_none_sharp),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonWidgets.verticalSpace(1),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.blockSizeHorizontal * 5,
                ),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Time Tracker Dashboard",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: AppConfig.newTextSize2,
                          ),
                        ),
                        const Text(
                          'Real-time institute activity and attendance tracking',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: MaterialButton(
                  onPressed: () {},
                  child: Text(
                    'View all',
                    style: TextStyle(
                      color: AppConfig.primaryAppClr1,
                      fontWeight: FontWeight.w600,
                      fontSize: AppConfig.newLabelSize3,
                    ),
                  ),
                ),
              ),
              const DashboardCard(),
              //CommonWidgets.verticalSpace(1),
              Padding(
                padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal * 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Student Time Log",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: AppConfig.newTextSize2,
                      ),
                    ),
                    const Text(
                      '06 Students Logged In',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              //student cards
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return StudentCard();
                },
              ),
              CommonWidgets.verticalSpace(2),
            ],
          ),
        ),
      ),
    );
  }
}
