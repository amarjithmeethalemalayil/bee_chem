import 'package:bee_chem/core/asset_helper/asset_helper.dart';
import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:bee_chem/features/adduser/presentation/pages/add_user.dart';
import 'package:bee_chem/features/home/presentation/bloc/fetch_user_bloc.dart';
import 'package:bee_chem/features/home/presentation/widgets/personal_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    context.read<FetchUserBloc>().add(FetchUsersEvent());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.specialTextColor[100],
      body: Column(
        children: [
          _topSection(),
          _searchSection(),
          Expanded(
            child: BlocBuilder<FetchUserBloc, FetchUserState>(
              builder: (context, state) {
                if (state is FetchUserLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FetchUserLoaded) {
                  if (state.users.isEmpty) {
                    return const Center(child: Text("No users found."));
                  }
                  return ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: state.users.length,
                    itemBuilder: (context, index) {
                      final user = state.users[index];
                      final role = user.roleDetails.isNotEmpty
                          ? user.roleDetails.first.role
                          : 'N/A';
                      return PersonnelCard(
                        name: "${user.firstName} ${user.lastName ?? ''}",
                        phone: user.contactNumber ?? 'N/A',
                        role: role,
                        address: user.address,
                        isActive: user.status == "1",
                      );
                    },
                  );
                } else if (state is FetchUserError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddUserPage()),
          );
        },
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.add, color: AppColors.appTextColor),
      ),
    );
  }

  Widget _topSection() {
    return Stack(
      children: [
        Container(
          height: 180.h,
          decoration: const BoxDecoration(
            color: AppColors.transparentColor,
            image: DecorationImage(
              image: AssetImage(AssetHelper.homeFrame),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 50.h,
          left: 20.w,
          right: 20.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _iconContainer(Icons.grid_view_rounded),
              _iconContainer(Icons.person),
            ],
          ),
        ),
        Positioned(
          bottom: 30.h,
          left: 0,
          right: 0,
          child: Center(
            child: Text(
              "Personnel Details List",
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
      ],
    );
  }

  Widget _iconContainer(IconData icon) {
    return Container(
      height: 40.h,
      width: 40.h,
      decoration: const BoxDecoration(
        color: AppColors.scaffoldBg,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.appTextColor),
    );
  }

  Widget _searchSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.scaffoldBg,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(color: AppColors.specialTextColor, blurRadius: 5),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _searchController,
                  onChanged: (query) {
                    context.read<FetchUserBloc>().add(SearchUsersEvent(query));
                  },
                  decoration: const InputDecoration(
                    hintText: "Search...",
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 10.h),
          GestureDetector(
            onTap: () => context.read<FetchUserBloc>().add(
              SearchUsersEvent(_searchController.text.trim()),
            ),
            child: CircleAvatar(
              radius: 25.r,
              backgroundColor: AppColors.primaryColor,
              child: Text("GO", style: Theme.of(context).textTheme.titleSmall),
            ),
          ),
        ],
      ),
    );
  }
}
