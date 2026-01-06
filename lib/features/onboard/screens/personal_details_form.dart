import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/file_picker.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/screens/channel_details_form.dart';
import 'package:vyoma/features/onboard/widgets/page_slide_transition.dart';
import 'package:vyoma/core/widgets/full_name_field.dart';
import 'package:vyoma/core/widgets/phone_no_field.dart';
import 'package:vyoma/core/widgets/roles_field.dart';

class PersonalDetailsForm extends StatelessWidget {
  const PersonalDetailsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final provider = context.read<AccDetailsMgmtProvider>();
    return Scaffold(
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
                  ...[
                    Text(
                      'Welcome Abroad',
                      style: Theme.of(context).textTheme.headlineSmall!
                          .copyWith(fontSize: 30, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Let\'s set up your profile',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                  const SizedBox(height: 30),
                  FormField<String>(
                    initialValue: context
                        .read<AccDetailsMgmtProvider>()
                        .profilePicPath,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Select your profile photo!";
                      }
                      return null;
                    },
                    builder: (field) => Consumer<AccDetailsMgmtProvider>(
                      builder: (context, provider, child) {
                        return Column(
                          children: [
                            Stack(
                              children: [
                                provider.profilePicPath.isNotEmpty
                                    ? CircleAvatar(
                                        radius: 88,
                                        backgroundImage: FileImage(
                                          File(provider.profilePicPath),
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
                                Positioned(
                                  bottom: 5,
                                  right: 5,
                                  child: GestureDetector(
                                    onTap: () async {
                                      final imagePath =
                                          await AppFilePicker.insertImage();
                                      if (imagePath.isNotEmpty) {
                                        provider.setProfilePicPath(imagePath);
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
                                  : 'Upload your photo',
                              style: Theme.of(context).textTheme.headlineSmall!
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
                  ),
                  ...[
                    const SizedBox(height: 30),
                    FullNameField(),
                    const SizedBox(height: 10),
                    PhoneNoField(),
                    const SizedBox(height: 10),
                    RolesField(),
                    const SizedBox(height: 70),
                  ],
                  // save button
                  SizedBox(
                    width: double.maxFinite,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: Colors.brown,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () async {
                        // await Supabase.instance.client.auth.signOut();
                        if (formKey.currentState!.validate()) {
                          provider.notify();
                          navigateToNextPage(
                            context: context,
                            page: ChannelDetailsForm(),
                          );
                        }
                      },
                      iconAlignment: IconAlignment.end,
                      icon: Icon(
                        Icons.arrow_right_alt,
                        color: Colors.white,
                        size: 22,
                      ),
                      label: Text(
                        'Save and Continue',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Your information is secure and private',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
