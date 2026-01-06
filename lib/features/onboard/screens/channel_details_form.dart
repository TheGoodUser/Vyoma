import 'dart:io';


import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/file_picker.dart';
import 'package:vyoma/core/widgets/channel_email_field.dart';
import 'package:vyoma/core/widgets/channel_name_field.dart';
import 'package:vyoma/core/widgets/channel_socials_field.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:vyoma/features/onboard/screens/onboard_wrapper.dart';

class ChannelDetailsForm extends StatelessWidget {
  const ChannelDetailsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final provider = context.watch<AccDetailsMgmtProvider>();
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
                      'Channel Details',
                      style: Theme.of(context).textTheme.headlineSmall!
                          .copyWith(fontSize: 30, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Fill up your channel information',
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
                        .channelLogoPath,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Select your channel logo!";
                      }
                      return null;
                    },
                    builder: (field) => Consumer<AccDetailsMgmtProvider>(
                      builder: (context, provider, child) {
                        return Stack(
                          children: [
                            provider.channelLogoPath.isNotEmpty
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.file(
                                      File(provider.channelLogoPath),
                                      height: 200,
                                    ),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5.0,
                                    ),
                                    child: DottedBorder(
                                      options: RoundedRectDottedBorderOptions(
                                        radius: Radius.circular(5),
                                        dashPattern: [8, 5],
                                        strokeWidth: 3,
                                        color: Theme.of(context).highlightColor,
                                        padding: EdgeInsets.all(16),
                                      ),
                                      child: SizedBox(
                                        height: 200,
                                        width: double.infinity,
                                        child: Column(
                                          spacing: 5,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            GestureDetector(
                                              onTap: () async {
                                                final imagePath =
                                                    await AppFilePicker.insertImage();
                                                if (imagePath.isNotEmpty) {
                                                  provider.setChannelLogoPath(
                                                    imagePath,
                                                  );
                                                  provider.notify();
                                                  field.didChange(imagePath);
                                                }
                                              },
                                              child: Container(
                                                padding: EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.blue.shade200,
                                                ),
                                                child: Icon(
                                                  Icons.file_upload_outlined,
                                                  color: Colors.blue.shade800,
                                                  size: 30,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              field.hasError
                                                  ? field.errorText.toString()
                                                  : 'Channel logo',
                                              textAlign: TextAlign.center,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall!
                                                  .copyWith(
                                                    color: field.hasError
                                                        ? Colors.redAccent
                                                        : null,
                                                    fontWeight: field.hasError
                                                        ? FontWeight.w700
                                                        : FontWeight.w500,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                            if (provider.channelLogoPath.isNotEmpty)
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    provider.setChannelLogoPath("");
                                    provider.notify();
                                  },
                                  child: Container(
                                    padding: EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: Colors.brown,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      size: 30,
                                      Icons.delete_outline_outlined,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                  ...[
                    const SizedBox(height: 30),
                    ChannelNameField(),
                    const SizedBox(height: 10),
                    ChannelEmailField(),
                    // Channel Socials,
                    ChannelSocialsField(),
                    const SizedBox(height: 50),
                  ],
                  // Complete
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
                      onPressed: (provider.isUploading || provider.dataUploaded)
                          ? null
                          : () async {
                              if (formKey.currentState!.validate()) {
                                await provider.uploadData();
                                if (context.mounted) {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => OnboardWrapper(),
                                    ),
                                  );
                                }
                              }
                            },
                      child: provider.isUploading
                          ? SizedBox(
                              height: 25,
                              width: 25,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                            )
                          : Text(
                              provider.dataUploaded
                                  ? 'Complete'
                                  : 'Save and Continue',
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
