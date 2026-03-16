import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/file_picker.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/widgets/blood_group_field.dart';
import 'package:vyoma/core/widgets/dob_field.dart';
import 'package:vyoma/core/widgets/full_name_field.dart';
import 'package:vyoma/core/widgets/image_viewer.dart';
import 'package:vyoma/core/widgets/navigate_back_button.dart';
import 'package:vyoma/core/widgets/phone_no_field.dart';
import 'package:vyoma/core/widgets/roles_field.dart';
import 'package:vyoma/features/home/screens/account/utils/avoid_pop.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class PersonalInfoEditPage extends StatelessWidget {
  const PersonalInfoEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Consumer<AccDetailsMgmtProvider>(
      builder: (context, provider, child) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) async {
            if (didPop) {
              if (kDebugMode) {
                debugPrint('[PERSONAL_INFO_EDIT_PAGE]: page tried to popped');
              }
            } else {
              await AvoidPop.call(context, provider);
            }
          },
          child: Scaffold(
            backgroundColor: Colors.grey.shade300,
            body: Container(
              width: double.infinity,
              height: double.infinity,
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.06),
                    blurRadius: 4,
                    spreadRadius: 0,
                    offset: Offset(0, 2),
                  ),
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 1.0),
                    blurRadius: 0,
                    spreadRadius: 0,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            NavigateBackButton(
                              onTap: () async {
                                await AvoidPop.call(context, provider);
                              },
                            ),
                            const SizedBox(width: 20),
                            Text(
                              'Edit Your Profile',
                              style: Theme.of(context).textTheme.headlineSmall!
                                  .copyWith(
                                    fontSize: 30,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        FormField<String>(
                          initialValue: provider.details.avatarUrl,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Select your profile photo!";
                            }
                            return null;
                          },
                          builder: (field) {
                            // It won't be null, because the avatar Url is
                            // already updated while onboarding process
                            final String imgPath = provider.details.avatarUrl!;

                            late ImageProvider profilePicImgProvider;

                            /// [DEBUG] It wont be null
                            if (isNetworkUrl(provider.details.avatarUrl!)) {
                              profilePicImgProvider = NetworkImage(imgPath);
                            } else {
                              profilePicImgProvider = FileImage(File(imgPath));
                            }

                            return Column(
                              children: [
                                Stack(
                                  children: [
                                    imgPath.isNotEmpty
                                        ? GestureDetector(
                                            onTap: () {
                                              showDialog(
                                                context: context,
                                                builder: (context) =>
                                                    ImageViewer(
                                                      imageProvider:
                                                          profilePicImgProvider,
                                                    ),
                                              );
                                            },
                                            child: CircleAvatar(
                                              radius: 88,
                                              backgroundImage:
                                                  profilePicImgProvider,
                                            ),
                                          )
                                        : Container(
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.grey.shade400,
                                              ),
                                            ),
                                            height: 150,
                                            width: 150,
                                            child: Center(
                                              child: Icon(
                                                Icons.person,
                                                size: 100,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),

                                    // select button
                                    Positioned(
                                      bottom: 5,
                                      right: 5,
                                      child: GestureDetector(
                                        onTap: () async {
                                          final imagePath =
                                              await AppFilePicker.insertImage();
                                          if (imagePath.isNotEmpty) {
                                            provider.details.avatarUrl =
                                                imagePath;
                                            field.didChange(imagePath);
                                          }
                                        },
                                        child: Container(
                                          padding: EdgeInsets.all(10),
                                          decoration: BoxDecoration(
                                            color: Colors.brown,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            size: 30,
                                            Icons.camera_alt_outlined,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  field.hasError
                                      ? field.errorText.toString()
                                      : 'Upload a new photo',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                        fontSize: 14,
                                        fontWeight: field.hasError
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: field.hasError
                                            ? Colors.redAccent
                                            : Colors.grey.shade600,
                                      ),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 30),
                        FullNameField(),
                        const SizedBox(height: 10),
                        PhoneNoField(),
                        const SizedBox(height: 10),
                        // role
                        FormField<String>(
                          initialValue: provider.details.role,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter your role!";
                            }
                            return null;
                          },
                          builder: (field) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RolesField(field: field),
                              const SizedBox(height: 5),
                              Padding(
                                padding: const EdgeInsets.only(left: 5.0),
                                child: Text(
                                  field.hasError
                                      ? field.errorText.toString()
                                      : '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                        fontSize: 13,
                                        fontWeight: field.hasError
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: field.hasError
                                            ? Colors.redAccent
                                            : Colors.grey.shade600,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        // blood group
                        FormField<String>(
                          initialValue: provider.details.bloodGroup,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Select your blood group!";
                            }
                            return null;
                          },
                          builder: (field) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BloodGroupField(field: field),
                              const SizedBox(height: 5),
                              Padding(
                                padding: const EdgeInsets.only(left: 5.0),
                                child: Text(
                                  field.hasError
                                      ? field.errorText.toString()
                                      : '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                        fontSize: 13,
                                        fontWeight: field.hasError
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: field.hasError
                                            ? Colors.redAccent
                                            : Colors.grey.shade600,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        // dob
                        FormField<String>(
                          initialValue: provider.details.dob,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter your date of birth!";
                            }
                            return null;
                          },
                          builder: (field) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DOBField(field: field),
                              const SizedBox(height: 5),
                              Padding(
                                padding: const EdgeInsets.only(left: 5.0),
                                child: Text(
                                  field.hasError
                                      ? field.errorText.toString()
                                      : 'Date of Birth',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(
                                        fontSize: 13,
                                        fontWeight: field.hasError
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: field.hasError
                                            ? Colors.redAccent
                                            : Colors.grey.shade600,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 70),

                        // save button
                        SizedBox(
                          width: double.maxFinite,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 18),
                              backgroundColor: Colors.brown,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed: (provider.isLoading)
                                ? null
                                : () async {
                                    if (formKey.currentState!.validate()) {
                                      await provider.uploadData();
                                      if (context.mounted) {
                                        Navigator.of(context).pop(true);
                                      }
                                    }
                                  },
                            child: provider.isLoading
                                ? SizedBox(
                                    height: 25,
                                    width: 25,
                                    child: CircularProgressIndicator(
                                      color: Colors.black,
                                      strokeWidth: 3,
                                    ),
                                  )
                                : Text(
                                    'Update',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(color: Colors.white),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
