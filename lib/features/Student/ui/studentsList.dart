import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:novox/features/Student/ui/AddStudent.dart' show AddStudent;

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import 'StudentCard.dart';

class StudentList extends StatelessWidget {
  const StudentList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddStudent()),
          );
        },
        child: const Icon(Icons.add),
      ),
      appBar: AppBar(title: const Text('Students List')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonWidgets.verticalSpace(2),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Over 1,240 students enrolled across\n all programs',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: AppConfig.newLabelSize5,
                      ),
                    ),
                  ),
                  CommonWidgets.verticalSpace(2),

                  //search field
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  StudentCard(),
                  CommonWidgets.verticalSpace(8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
