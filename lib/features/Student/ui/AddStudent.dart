import 'package:board_datetime_picker/board_datetime_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';
import '../bloc/bloc_searchExpense/search_expense_bloc.dart';

class AddStudent extends StatelessWidget {
  AddStudent({super.key});
  final ValueNotifier<bool> searchEnabled = ValueNotifier(false);
  final ValueNotifier<bool> paymentSearchEnabled = ValueNotifier(false);
  final List<String> departmentList = [
    'HR',
    'Finance',
    'IT',
    'Marketing',
    'Sales',
  ];
  final List<String> roleDate = ['Lead Teacher', 'Teacher', 'Other'];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SearchExpenseBloc(allItems: departmentList),
        ),
        BlocProvider(
          create: (context) => SearchExpenseBloc(allItems: roleDate),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Add New Student')),
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal * 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocBuilder<SearchExpenseBloc, SearchExpenseState>(
                        builder: (context, state) {
                          return TextFormField(
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: "Add Student Name",
                              labelStyle: const TextStyle(
                                color: AppConfig.primaryAppClr,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(
                                  color: AppConfig.primaryAppClr,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(
                                  color: AppConfig.primaryAppClr,
                                ),
                              ),
                            ),
                            onTap: () => searchEnabled.value = true,
                            onFieldSubmitted: (value) =>
                                searchEnabled.value = false,
                            onTapOutside: (event) =>
                                searchEnabled.value = false,
                            onChanged: (value) {
                              context.read<SearchExpenseBloc>().add(
                                OnSearchingQueryEvent(query: value),
                              );
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your name';
                              }
                              return null;
                            },
                          );
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: searchEnabled,
                        builder: (context, value, child) {
                          return (value == true)
                              ? searchContainer(departmentList)
                              : const SizedBox();
                        },
                      ),
                      CommonWidgets.verticalSpace(2),
                      textFormField(
                        title: 'Add Date of Birth',
                        context: context,
                      ),
                      CommonWidgets.verticalSpace(2),
                      TextFormField(
                        onTap: () async {
                          final result = await showBoardDateTimePicker(
                            context: context,
                            pickerType: DateTimePickerType.datetime,
                          );
                        },
                        // controller: ,
                        keyboardType: TextInputType.none,
                        decoration: InputDecoration(
                          labelText: 'Add payment date',
                          labelStyle: const TextStyle(
                            color: AppConfig.primaryAppClr,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: AppConfig.primaryAppClr,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                              color: AppConfig.primaryAppClr,
                            ),
                          ),
                        ),
                      ),
                      CommonWidgets.verticalSpace(2),
                      // textFormField(title: 'Payment method', context: context),
                      BlocBuilder<SearchExpenseBloc, SearchExpenseState>(
                        builder: (context, state) {
                          return TextFormField(
                            keyboardType: TextInputType.text,
                            decoration: InputDecoration(
                              labelText: "Add Email",
                              labelStyle: const TextStyle(
                                color: AppConfig.primaryAppClr,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(
                                  color: AppConfig.primaryAppClr,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(
                                  color: AppConfig.primaryAppClr,
                                ),
                              ),
                            ),
                            onTap: () => paymentSearchEnabled.value = true,
                            onFieldSubmitted: (value) =>
                                paymentSearchEnabled.value = false,
                            onTapOutside: (event) =>
                                paymentSearchEnabled.value = false,
                            onChanged: (value) {
                              context.read<SearchExpenseBloc>().add(
                                OnSearchingQueryEvent(query: value),
                              );
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              return null;
                            },
                          );
                        },
                      ),
                      ValueListenableBuilder(
                        valueListenable: paymentSearchEnabled,
                        builder: (context, value, child) {
                          return (value == true)
                              ? searchContainer(roleDate)
                              : const SizedBox();
                        },
                      ),
                      CommonWidgets.verticalSpace(2),
                      textFormField(title: 'Add description', context: context),
                      CommonWidgets.verticalSpace(2),
                      Container(
                        alignment: Alignment.center,
                        width: SizeConfig.blockSizeHorizontal * 40,
                        height: SizeConfig.blockSizeVertical * 5.5,
                        padding: EdgeInsets.symmetric(
                          vertical: SizeConfig.blockSizeHorizontal * 2,
                          horizontal: SizeConfig.blockSizeHorizontal * 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.0),
                          gradient: const LinearGradient(
                            begin: Alignment.topRight,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppConfig.gradientClr1,
                              AppConfig.primaryAppClr,
                            ],
                          ),
                        ),
                        child: Text(
                          'Submit',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: AppConfig.newLabelSize5,
                            color: AppConfig.WhiteClr,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textFormField({required String title, required context}) {
    return TextFormField(
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        labelText: title,
        labelStyle: const TextStyle(color: AppConfig.primaryAppClr),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppConfig.primaryAppClr),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppConfig.primaryAppClr),
        ),
      ),
      onTap: () => (title == 'Add expense type' || title == 'Payment method')
          ? searchEnabled.value = true
          : null,
      onFieldSubmitted: (value) => searchEnabled.value = false,
      onTapOutside: (event) => searchEnabled.value = false,
      onChanged: (value) {
        context.read<SearchExpenseBloc>().add(
          OnSearchingQueryEvent(query: value),
        );
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your name';
        }
        return null;
      },
    );
  }

  //widget to show search fields
  Widget searchContainer(List<String> searchData) {
    return BlocBuilder<SearchExpenseBloc, SearchExpenseState>(
      // buildWhen: (previous, current) => SearchUpdated == ,
      builder: (context, state) {
        if (state is SearchUpdated) {
          return Wrap(
            children: [
              for (int i = 0; i < state.filteredList.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Chip(
                    label: Text(state.filteredList[i]),
                    avatar: const Icon(Icons.shopify_sharp),
                  ),
                ),
            ],
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
