import 'package:bee_chem/core/theme/app_colors.dart';
import 'package:bee_chem/core/utils/messenger.dart';
import 'package:bee_chem/core/utils/my_validator.dart';
import 'package:bee_chem/core/widgets/commone_top_section.dart';
import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';
import 'package:bee_chem/features/adduser/presentation/bloc/add_user_bloc.dart';
import 'package:bee_chem/features/adduser/presentation/widgets/app_text_field.dart';
import 'package:bee_chem/features/adduser/presentation/widgets/small_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddUserPage extends StatefulWidget {
  const AddUserPage({super.key});

  @override
  State<AddUserPage> createState() => _AddUserPageState();
}

class _AddUserPageState extends State<AddUserPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _suburbController = TextEditingController();
  final _stateController = TextEditingController();
  final _postCodeController = TextEditingController();
  final _contactController = TextEditingController();
  final _countryController = TextEditingController();
  final _notesController = TextEditingController();

  double _latitude = 0.0;
  double _longitude = 0.0;
  String? _selectedRole;
  int? _roleId;
  int _notesLength = 0;
  bool _status = false;

  @override
  void initState() {
    super.initState();
    context.read<AddUserBloc>().add(FetchUserRoles());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _suburbController.dispose();
    _stateController.dispose();
    _postCodeController.dispose();
    _contactController.dispose();
    _countryController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.specialTextColor[100],
      body: BlocConsumer<AddUserBloc, AddUserState>(
        listener: _blocListener,
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CommonTopSection(topText: "Personal Details"),
                SizedBox(height: 20.h),
                _buildForm(state),
              ],
            ),
          );
        },
      ),
    );
  }

  void _blocListener(BuildContext context, AddUserState state) {
    if (state is AddUserSuccess) {
      Messenger.showSnackBar(context, "User added successfully");
      Navigator.pop(context);
    } else if (state is LocationFetching) {
      Messenger.showSnackBar(context, "Fetching Location...");
    } else if (state is LocationLoaded) {
      setState(() {
        _latitude = state.location.latitude;
        _longitude = state.location.longitude;
      });
    } else if (state is AddUserError) {
      Messenger.showSnackBar(context, state.message);
    }
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h, bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
      ),
    );
  }

  Widget _buildForm(AddUserState state) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Full Name'),
            AppTextField(
              controller: _nameController,
              hint: 'Please type',
              validator: MyValidator.validateRequiredField,
            ),
            _buildLabel('Address'),
            AppTextField(
              controller: _addressController,
              hint: 'Please type',
              prefix: Icons.location_on,
              validator: MyValidator.validateRequiredField,
              suffix: IconButton(
                onPressed: () =>
                    context.read<AddUserBloc>().add(FetchLocationEvent()),
                icon: const Icon(Icons.my_location),
              ),
            ),
            Row(
              children: [
                Text("Latitude: $_latitude"),
                SizedBox(width: 10.w),
                Text("Longitude: $_longitude"),
              ],
            ),

            _buildLabel('Suburb'),
            AppTextField(
              controller: _suburbController,
              hint: 'Please type',
              validator: MyValidator.validateRequiredField,
            ),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('State'),
                      AppTextField(
                        controller: _stateController,
                        hint: 'Please type',
                        validator: MyValidator.validateRequiredField,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Post Code'),
                      AppTextField(
                        controller: _postCodeController,
                        hint: 'Please type',
                        validator: MyValidator.validateRequiredField,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            _buildLabel('Country'),
            AppTextField(
              controller: _countryController,
              hint: 'Please type',
              validator: MyValidator.validateRequiredField,
            ),

            _buildLabel('Contact Number'),
            AppTextField(
              controller: _contactController,
              hint: 'Please type',
              type: TextInputType.phone,
              validator: MyValidator.validateRequiredField,
            ),

            _buildLabel('Role'),
            _buildRoleSection(state),

            _buildLabel('Additional Notes'),
            _buildNotesField(),

            SizedBox(height: 16.h),
            _buildStatusToggle(),

            SizedBox(height: 30.h),
            _buildButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleSection(AddUserState state) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBg,
        borderRadius: BorderRadius.circular(16.r),
      ),
      padding: EdgeInsets.all(12.w),
      height: 200.h,
      child: Builder(
        builder: (context) {
          if (state is UserRoleLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is UserRoleLoaded) {
            return ListView(
              padding: EdgeInsets.zero,
              children: state.roles.map<Widget>((role) {
                final isSelected = _selectedRole == role.role;
                return CheckboxListTile(
                  title: Text(role.role),
                  value: isSelected,
                  activeColor: AppColors.appTextColor,
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _selectedRole = role.role;
                        _roleId = role.id;
                      } else {
                        _selectedRole = null;
                        _roleId = null;
                      }
                    });
                  },
                );
              }).toList(),
            );
          } else if (state is UserRoleFetchingError) {
            return Center(
              child: Text(
                'Error: ${state.message}',
                style: const TextStyle(color: AppColors.errorColor),
              ),
            );
          } else {
            return Center(
              child: ElevatedButton(
                onPressed: () =>
                    context.read<AddUserBloc>().add(FetchUserRoles()),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.appTextColor,
                  foregroundColor: AppColors.scaffoldBg,
                ),
                child: const Text("Load Roles"),
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildNotesField() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.scaffoldBg,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(8),
      child: TextField(
        controller: _notesController,
        maxLength: 500,
        maxLines: 5,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Please type',
          counterText: '',
        ),
        onChanged: (text) => setState(() => _notesLength = text.length),
      ),
    );
  }

  Widget _buildStatusToggle() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: AppColors.scaffoldBg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Status", style: Theme.of(context).textTheme.titleSmall),
          Switch(
            value: _status,
            activeThumbColor: AppColors.successColor,
            onChanged: (value) => setState(() => _status = value),
          ),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        SmallButton(onPressed: () => Navigator.pop(context)),
        SizedBox(width: 12.w),
        SmallButton(
          ifSave: true,
          onPressed: () {
            if (_formKey.currentState!.validate()) _addUser();
          },
        ),
      ],
    );
  }

  void _addUser() {
    if (_roleId == null) {
      Messenger.showSnackBar(context, "Please select a role");
      return;
    }

    final userEntity = AddUserEntity(
      firstName: _nameController.text.trim(),
      address: _addressController.text.trim(),
      contactNumber: _contactController.text.trim(),
      latitude: "$_latitude",
      longitude: "$_longitude",
      country: _countryController.text.trim(),
      postcode: _postCodeController.text.trim(),
      state: _stateController.text.trim(),
      additionalNotes: _notesController.text.trim(),
      suburb: _suburbController.text.trim(),
      roleId: _roleId!,
      status: _status,
    );

    context.read<AddUserBloc>().add(SaveTapped(user: userEntity));
  }
}
