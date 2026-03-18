import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';
import '../../home/ui/home_screen.dart';
import '../Widgets/email_inpt_field.dart';
import '../Widgets/password_inpt_field.dart';
import '../bloc/basic_auth_bloc.dart';
import 'LoginScreen.dart';

class SingupScreen extends StatelessWidget {
  SingupScreen({super.key});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BasicAuthBloc(),
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.blockSizeHorizontal * 7),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sign up',
                    style: TextStyle(
                      color: AppConfig.primaryAppClr,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  CommonWidgets.verticalSpace(5),
                  Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        BlocBuilder<BasicAuthBloc, BasicAuthState>(
                          builder: (context, state) {
                            return TextFormField(
                              onChanged: (value) => context
                                  .read<BasicAuthBloc>()
                                  .add(NameChanged(value)),
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                labelText: 'Name',
                                prefixIconColor: AppConfig.primaryAppClr,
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
                                prefixIcon: const Icon(Icons.person_2_outlined),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            );
                          },
                        ),

                        CommonWidgets.verticalSpace(3),
                        const EmailInputField(),
                        CommonWidgets.verticalSpace(3),
                        const PasswordInputField(),

                        CommonWidgets.verticalSpace(5),
                        BlocConsumer<BasicAuthBloc, BasicAuthState>(
                          listener: (context, state) {
                            if (state.status == FormStatus.success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Sign up successful'),
                                ),
                              );
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => const HomeScreen(),
                                ),
                                (Route<dynamic> route) => false,
                              );
                            } else if (state.status == FormStatus.error) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    state.errorMsg ?? 'Sign up failed!',
                                  ),
                                ),
                              );
                            }
                          },
                          builder: (context, state) {
                            if (state.status == FormStatus.pending) {
                              return Center(
                                child: CommonWidgets.loadingCircle(),
                              );
                            }
                            return ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<BasicAuthBloc>().add(
                                    FormSubmit(),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppConfig.primaryAppClr,
                                shadowColor: AppConfig.primaryContainerClr,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.0),
                                ),
                                minimumSize: Size(
                                  SizeConfig.blockSizeHorizontal * 85,
                                  SizeConfig.blockSizeVertical * 6.5,
                                ),
                              ),
                              child: const Text(
                                'Create account',
                                style: TextStyle(
                                  color: AppConfig.WhiteClr,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 20,
                                ),
                              ),
                            );
                          },
                        ),
                        CommonWidgets.verticalSpace(5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: SizeConfig.safeBlockHorizontal! * 37,
                              child: const Divider(endIndent: 5),
                            ),
                            const Text('Or'),
                            SizedBox(
                              width: SizeConfig.safeBlockHorizontal! * 37,
                              child: const Divider(indent: 5),
                            ),
                          ],
                        ),
                        CommonWidgets.verticalSpace(5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have account ?"),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Sign In',
                                style: TextStyle(
                                  color: AppConfig.primaryAppClr1,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
