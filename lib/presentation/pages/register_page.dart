import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:planify/presentation/bloc/register/register_bloc.dart';
import 'package:planify/presentation/pages/login_page.dart';
import 'package:planify/presentation/pages/product_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  static const String routeName = '/register';

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegisterBloc, RegisterState>(
        listener: (context, state) {
          if (state.status == RegisterStatus.success) {
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(ProductPage.routeName, (route) => false);
          } else if (state.status == RegisterStatus.error &&
              state.message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message!)));
          }
        },
        builder: (context, state) {
          final isLoading = state.status == RegisterStatus.loading;
          return Center(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: .symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: .center,
                  crossAxisAlignment: .center,
                  mainAxisSize: .max,
                  children: [
                    TextFormField(
                      controller: _emailController,
                      validator: (value) {
                        if (value?.isEmpty ?? false) {
                          return "Please enter email";
                        }
                        return null;
                      },
                      keyboardType: .emailAddress,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        label: Text('Email'),
                        hint: Text('Enter email'),
                      ),
                    ),

                    SizedBox(height: 8),

                    TextFormField(
                      controller: _passwordController,
                      validator: (value) {
                        if (value?.isEmpty ?? false) {
                          return "Please enter password";
                        }
                        if ((value?.length ?? 0) < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                      obscureText: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        label: Text('Password'),
                        hint: Text('Enter password'),
                      ),
                    ),
                    SizedBox(height: 8),

                    ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              if (!_formKey.currentState!.validate()) return;
                              context.read<RegisterBloc>().add(
                                RegisterSubmitEvent(
                                  email: _emailController.text.trim(),
                                  password: _passwordController.text.trim(),
                                ),
                              );
                            },
                      child: isLoading
                          ? SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text('Register'),
                    ),
                    TextButton(
                      onPressed: isLoading
                          ? null
                          : () => Navigator.of(context).pushNamedAndRemoveUntil(
                              LoginPage.routeName,
                              (route) => false,
                            ),
                      child: Text('Already have an account? Login'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
