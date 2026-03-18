import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Components/CommonWidgets.dart';
import '../../../Configurations/AppConfig.dart';
import '../../../Configurations/SizeConfg.dart';
import '../../home/ui/bottomNavigation.dart';
import '../../home/ui/home_screen.dart';
import '../Widgets/email_inpt_field.dart';
import '../Widgets/password_inpt_field.dart';
import '../bloc/basic_auth_bloc.dart';
import 'SignupScreen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonWidgets.verticalSpace(3),
                  Icon(Icons.person, size: 60, color: AppConfig.primaryAppClr),
                  const Text(
                    'Sign in',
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
                        const EmailInputField(),
                        CommonWidgets.verticalSpace(2),
                        const PasswordInputField(),
                        Align(
                          alignment: Alignment.topRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Forgot Password ?',
                              style: TextStyle(color: AppConfig.primaryAppClr1),
                            ),
                          ),
                        ),
                        CommonWidgets.verticalSpace(2),
                        BlocConsumer<BasicAuthBloc, BasicAuthState>(
                          listener: (context, state) {
                            if (state.status == FormStatus.success) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Login successful..welcome to novox.',
                                  ),
                                ),
                              );
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const BottomNavigation(),
                                ),
                                (Route<dynamic> route) => false,
                              );
                            } else if (state.status == FormStatus.error) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    state.errorMsg ?? 'Login failed!',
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
                                  //go to home screen
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const BottomNavigation(),
                                    ),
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
                                'Login',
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
                            const Text("Don't have an account ?"),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SingupScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                'Sign up',
                                style: TextStyle(
                                  color: AppConfig.primaryAppClr1,
                                  fontWeight: FontWeight.w700,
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
