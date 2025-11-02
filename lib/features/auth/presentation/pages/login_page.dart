import 'package:bee_chem/core/asset_helper/asset_helper.dart';
import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:bee_chem/core/utils/messenger.dart';
import 'package:bee_chem/core/utils/my_validator.dart';
import 'package:bee_chem/core/widgets/app_btn.dart';
import 'package:bee_chem/features/auth/presentation/bloc/login_bloc.dart';
import 'package:bee_chem/features/auth/presentation/widgets/login_textfield.dart';
import 'package:bee_chem/features/auth/presentation/widgets/my_check_box.dart';
import 'package:bee_chem/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            Messenger.showSnackBar(context, state.message, isError: true);
          } else if (state is LoginSuccess) {
            Messenger.showSnackBar(context, 'Login Successful!');
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          }
        },
        builder: (context, state) {
          if (state is LoginLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            );
          }
          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 40.h).copyWith(top: 0),
              reverse: true,
              physics: NeverScrollableScrollPhysics(),
              child: Column(
                children: [
                  _topSection(),
                  SizedBox(height: 30.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        Text(
                          "Welcome Back!",
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          "Login to your account",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.specialTextColor),
                        ),
                        SizedBox(height: 20.h),
                        LoginTextfield(
                          hintText: "Email",
                          prefixIcon: Icons.email_outlined,
                          controller: _emailController,
                          validator: MyValidator.validateEmail,
                        ),
                        BlocBuilder<LoginBloc, LoginState>(
                          builder: (context, state) {
                            bool isPasswordVisible = false;
                            if (state is PasswordVisibilityToggled) {
                              isPasswordVisible = state.isPasswordVisible;
                            }
                            return LoginTextfield(
                              hintText: "Password",
                              prefixIcon: Icons.lock_outline,
                              controller: _passwordController,
                              obscureText: !isPasswordVisible,
                              validator: MyValidator.validatePassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  isPasswordVisible
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                                onPressed: () {
                                  context.read<LoginBloc>().add(
                                    ShowPasswordToggled(
                                      isPasswordVisible: !isPasswordVisible,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),

                        _forgotPasswordText(),
                        SizedBox(height: 10.h),
                        LoginButton(onPressed: _onLogin, btnText: "Login"),
                        _orPart(),
                        _signUpSection(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _onLogin() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();
      context.read<LoginBloc>().add(
        LoginTapped(email: email, password: password),
      );
    }
  }

  Widget _topSection() {
    return Container(
      width: double.infinity,
      height: 350.h,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AssetHelper.loginPageImage),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50.h),
            Image.asset(AssetHelper.loginPageIcon, width: 100.w, height: 100.h),
            SizedBox(height: 20.h),
            Text(
              'BEE CHEM',
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }

  Widget _forgotPasswordText() {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        bool isChecked = false;
        if (state is CheckboxState) {
          isChecked = state.isChecked;
        }
        return Row(
          children: [
            MyCheckBox(
              value: isChecked,
              onChanged: (val) =>
                  context.read<LoginBloc>().add(CheckboxToggled(val!)),
            ),
            Text(
              "Remind me",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: Text(
                "Forgot Password?",
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: AppColors.primaryColor),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _orPart() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Row(
        children: [
          Expanded(child: Divider(thickness: 1.h)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            child: Text("OR", style: Theme.of(context).textTheme.titleSmall),
          ),
          Expanded(child: Divider(thickness: 1.h)),
        ],
      ),
    );
  }

  Widget _signUpSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: RichText(
        text: TextSpan(
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontSize: 16.sp),
          children: [
            const TextSpan(text: "Don't have an account? "),
            TextSpan(
              text: "SignUp",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
