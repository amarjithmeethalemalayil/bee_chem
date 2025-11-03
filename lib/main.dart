import 'package:bee_chem/core/di_container.dart';
import 'package:bee_chem/core/theme/app_theme.dart';
import 'package:bee_chem/features/adduser/presentation/cubit/add_user_form_cubit.dart';
import 'package:bee_chem/features/auth/presentation/bloc/login_bloc.dart';
import 'package:bee_chem/features/auth/presentation/pages/login_page.dart';
import 'package:bee_chem/features/home/presentation/bloc/fetch_user_bloc.dart';
import 'package:bee_chem/features/adduser/presentation/bloc/add_user_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(428, 926),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<LoginBloc>(create: (_) => sl<LoginBloc>()),
            BlocProvider<FetchUserBloc>(create: (_) => sl<FetchUserBloc>()),
            BlocProvider<AddUserBloc>(create: (_) => sl<AddUserBloc>()),
            BlocProvider<AddUserFormCubit>(create: (_) => AddUserFormCubit()),
          ],
          child: MaterialApp(
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            home: const LoginPage(),
          ),
        );
      },
    );
  }
}
