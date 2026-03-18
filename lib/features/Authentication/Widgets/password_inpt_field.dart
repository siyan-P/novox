import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Configurations/AppConfig.dart';
import '../bloc/basic_auth_bloc.dart';

class PasswordInputField extends StatefulWidget {
  const PasswordInputField({super.key});

  @override
  State<PasswordInputField> createState() => _PasswordInputFieldState();
}

class _PasswordInputFieldState extends State<PasswordInputField> {
  bool isVisible = false;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BasicAuthBloc, BasicAuthState>(
      builder: (context, state) {
        return TextFormField(
          onChanged: (value) =>
              context.read<BasicAuthBloc>().add(PasswordChanged(value)),
          obscureText: isVisible ? false : true,
          decoration: InputDecoration(
              labelText: 'Password',
              prefixIconColor: AppConfig.primaryAppClr,
              labelStyle: const TextStyle(color: AppConfig.primaryAppClr),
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
              suffixIconColor: AppConfig.primaryAppClr,
              suffixIcon: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: IconButton(
                    onPressed: () {
                      //navigate to forgotten password page.
                      setState(() {
                        isVisible = !isVisible;
                      });
                    },
                    icon: const Icon(Icons.remove_red_eye_outlined)),
              ),
              prefixIcon: const Icon(Icons.password_outlined)),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            } else if (value.length < 6) {
              return 'Password must be at least 6 characters long';
            }
            return null;
          },
        );
      },
    );
  }
}
