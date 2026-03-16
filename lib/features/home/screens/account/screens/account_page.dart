import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/widgets/image_viewer.dart';
import 'package:vyoma/features/auth/providers/auth_provider.dart';
import 'package:vyoma/features/home/screens/account/providers/app_reset_provider.dart';
import 'package:vyoma/features/home/screens/account/screens/accounts_page_shimmer.dart';
import 'package:vyoma/features/home/screens/account/screens/channel_info_edit_page.dart';
import 'package:vyoma/features/home/screens/account/screens/id_card_page.dart';
import 'package:vyoma/features/home/screens/account/screens/personal_info_edit_page.dart';
import 'package:vyoma/features/home/screens/account/utils/list_reset_methods.dart';
import 'package:vyoma/features/home/screens/account/widgets/custom_list_tile.dart';
import 'package:vyoma/features/home/screens/account/widgets/log_out_dialog.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.read<AuthProvider>();
    return Consumer2<AccDetailsMgmtProvider, AppResetProvider>(
      builder: (context, accProvider, resetProvider, child) {
        if (accProvider.isLoading) {
          return AccountPageShimmer();
        }

        if (accProvider.hasData) {
          ImageProvider foregroundImageProvider =
              isNetworkUrl(accProvider.details.avatarUrl!)
              ? NetworkImage(accProvider.details.avatarUrl!)
              : FileImage(File(accProvider.details.avatarUrl!));
          ImageProvider backgroundImageProvider =
              isNetworkUrl(accProvider.details.channelLogo!)
              ? NetworkImage(accProvider.details.channelLogo!)
              : FileImage(File(accProvider.details.channelLogo!));
          return Container(
            height: double.infinity,
            color: Colors.grey.shade300,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // profile picture
                      Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.topCenter,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              width: double.infinity,
                              height: 200,
                              child: GestureDetector(
                                onTap: () {
                                  showDialog(
                                    barrierDismissible: true,
                                    context: context,
                                    builder: (context) {
                                      return ImageViewer(
                                        imageProvider: backgroundImageProvider,
                                      );
                                    },
                                  );
                                },
                                child: Image(
                                  image: backgroundImageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -60,
                            child: GestureDetector(
                              onTap: () {
                                showDialog(
                                  barrierDismissible: true,
                                  context: context,
                                  builder: (context) {
                                    return ImageViewer(
                                      imageProvider: foregroundImageProvider,
                                    );
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1.5,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: CircleAvatar(
                                  radius: 80,
                                  backgroundImage: foregroundImageProvider,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 80),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Column(
                          spacing: 4,
                          children: [
                            CustomListTile(
                              icon: Icon(Icons.person_outline),
                              title: 'Profile',
                              subtitle: 'name, email, phone',
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PersonalInfoEditPage(),
                                ),
                              ),
                            ),
                            // Members
                            CustomListTile(
                              icon: Icon(Icons.people_alt_outlined),
                              title: 'Team',
                              subtitle: 'add, remove, notify',
                              onPressed: () {},
                            ),
                            // Channel
                            CustomListTile(
                              icon: Icon(Icons.newspaper_outlined),
                              title: 'Channel',
                              subtitle: 'edit channel information',
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChannelInfoEditPage(),
                                ),
                              ),
                            ),
                            // ID Card
                            CustomListTile(
                              icon: Icon(Icons.call_to_action_outlined),
                              title: 'ID Card',
                              subtitle: 'generate id, download id, ',
                              onPressed: () => showDialog(
                                context: context,
                                builder: (context) => IdCardPage(),
                              ),
                            ),
                            // Contact
                            CustomListTile(
                              icon: Icon(Icons.call_outlined),
                              title: 'Contact Us',
                              subtitle: 'call, email, socials',
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),
                      // Logout
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: CustomListTile(
                          icon: Icon(
                            Icons.logout_outlined,
                            color: Colors.white,
                          ),
                          iconBackgroundColor: Colors.redAccent.shade100,
                          title: 'Logout',
                          onPressed: !resetProvider.isLoading
                              ? () async {
                                  // show loading dialog
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (context) {
                                      return LogOutDialog();
                                    },
                                  );

                                  // start resetting app's state
                                  await resetProvider.start(
                                    resetMethods: ResetMethods(
                                      context: context,
                                    ).methods,
                                  );

                                  if (context.mounted) {
                                    // close the pop up
                                    Navigator.pop(context);

                                    if (resetProvider.isResetDone) {
                                      /// reset the Reset Provider
                                      resetProvider.reset();
                                    }

                                    /// finally logout
                                    await authProvider.logout();
                                  }
                                }
                              : null,
                        ),
                      ),

                      const SizedBox(height: 20),
                      // Copyright
                      Text(
                        '© 2024 Vyoma. All Rights Reserved.',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          );
        } else {
          return Center(child: Text(accProvider.error));
        }
      },
    );
  }
}
