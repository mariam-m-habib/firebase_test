import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../home/home_screen.dart';
import 'create_account_cubit.dart';
import 'create_account_state.dart';

class CreateAccountScreen extends StatelessWidget {
  CreateAccountScreen({super.key});

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateAccountCubit(),
      child: Scaffold(
        appBar: AppBar(title: Text("Create Account")),
        body: BlocConsumer<CreateAccountCubit, CreateAccountState>(
          listener: (context, state) {
            if (state is CreateAccountSuccess) {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => HomeScreen()),);
            } else if (state is CreateAccountError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(controller: nameController,decoration: InputDecoration(labelText: "Name"),),
                    SizedBox(height: 10),
                    TextField(controller: emailController,decoration: InputDecoration(labelText: "Email"),),
                    SizedBox(height: 10),
                    TextField(controller: passwordController,
                         obscureText: true,
                       decoration: InputDecoration(labelText: "Password"),
                    ),
                    SizedBox(height: 10),
                    TextField(controller: phoneController,
                      decoration: InputDecoration(labelText: "Phone Number"),
                    ),
                    SizedBox(height: 20),
                    state is CreateAccountLoading ? CircularProgressIndicator()
                        : ElevatedButton(
                            onPressed: () {
                              context.read<CreateAccountCubit>().createAccount(
                                    name: nameController.text,
                                    email: emailController.text,
                                    password: passwordController.text,
                                    phone: phoneController.text,
                                  );
                            },
                            child: Text("Sign Up"),
                          ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}