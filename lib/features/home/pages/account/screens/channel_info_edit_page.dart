import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/file_picker.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/widgets/channel_email_field.dart';
import 'package:vyoma/core/widgets/channel_name_field.dart';
import 'package:vyoma/core/widgets/channel_socials_field.dart';
import 'package:vyoma/core/widgets/image_viewer.dart';
import 'package:vyoma/core/widgets/navigate_back_button.dart';
import 'package:vyoma/features/home/pages/account/utils/avoid_pop.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ChannelInfoEditPage extends StatelessWidget {
  const ChannelInfoEditPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Consumer<AccDetailsMgmtProvider>(
      builder: (context, provider, child) {
        late ImageProvider channelLogoProvider;
        if (provider.channelLogoPath.isNotEmpty) {
          if (isNetworkUrl(provider.channelLogoPath)) {
            channelLogoProvider = NetworkImage(provider.channelLogoPath);
          } else {
            channelLogoProvider = FileImage(File(provider.channelLogoPath));
          }
        }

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
                      Row(
                        children: [
                          NavigateBackButton(
                            onTap: () async {
                              await AvoidPop.call(context, provider);
                            },
                          ),
                          const SizedBox(width: 20),
                          Text(
                            'Edit Channel Info.',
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
                        initialValue: context
                            .read<AccDetailsMgmtProvider>()
                            .channelLogoPath,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Select your channel logo!";
                          }
                          return null;
                        },
                        builder: (field) => Stack(
                          children: [
                            provider.channelLogoPath.isNotEmpty
                                ? GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => ImageViewer(
                                          imageProvider: channelLogoProvider,
                                        ),
                                      );
                                    },
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Image(
                                        image: channelLogoProvider,
                                        height: 200,
                                      ),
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
                        ),
                      ),
                      const SizedBox(height: 30),
                      ChannelNameField(),
                      const SizedBox(height: 10),
                      ChannelEmailField(),
                      // Channel Socials,
                      ChannelSocialsField(),
                      const SizedBox(height: 50),

                      // Update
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
                          onPressed: (provider.isUploading)
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    await provider.uploadData();
                                    if (context.mounted &&
                                        provider.dataUploaded) {
                                      Navigator.of(context).pop(true);
                                    }
                                  }
                                },
                          child: provider.isUploading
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
                      Text(
                        'Your information is secure and private',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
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
