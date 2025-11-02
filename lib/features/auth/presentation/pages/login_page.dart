import 'package:bee_chem/core/asset_helper/asset_helper.dart';
import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:bee_chem/core/widgets/app_btn.dart';
import 'package:bee_chem/features/auth/presentation/widgets/login_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _topSection(),
          SizedBox(height: 30.h),
          Expanded(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  children: [
                    Text(
                      "Welcome Back!",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "login to your account",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.specialTextColor,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    EmailTextField(
                      hintText: "Email",
                      prefixIcon: Icons.email_outlined,
                    ),
                    EmailTextField(
                      hintText: "Password",
                      prefixIcon: Icons.lock_outline,
                      obscureText: true,
                    ),
                    _forgotPasswordText(),
                    LoginButton(onPressed: () {}, btnText: "Login"),
                    _orPart(),
                    _signUpSection(context),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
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
            Text('BEE CHEM', style: Theme.of(context).textTheme.headlineLarge),
          ],
        ),
      ),
    );
  }

  Widget _forgotPasswordText() {
    return Row(
      children: [
        Checkbox(
          value: true,
          onChanged: (boo) {},
          fillColor: WidgetStateProperty.all(AppColors.primaryColor),
        ),
        Text(
          "Remind me",
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        Spacer(),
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
            const TextSpan(text: "Dont't have an account? "),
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
