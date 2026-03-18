import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Configurations/AppConfig.dart';
import '../bloc/basic_auth_bloc.dart';

class EmailInputField extends StatelessWidget {
  const EmailInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BasicAuthBloc, BasicAuthState>(
      builder: (context, state) {
        return TextFormField(
          onChanged: (value) =>
              context.read<BasicAuthBloc>().add(EmailChanged(value)),
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
              labelText: 'Email',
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
              prefixIcon: const Icon(Icons.email_outlined)),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your email';
            } else if (!RegExp(
                    r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$')
                .hasMatch(value)) {
              return 'Please enter a valid email';
            }
            return null;
          },
        );
      },
    );
  }
}
