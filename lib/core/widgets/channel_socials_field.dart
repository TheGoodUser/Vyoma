import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/socials_list_enum.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ChannelSocialsField extends StatelessWidget {
  const ChannelSocialsField({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AccDetailsMgmtProvider>(
      builder: (context, provider, child) {
        final tec = TextEditingController();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BoxTitle(title: 'Channel Socials'),
            TextField(
              decoration: InputDecoration(
                suffix: GestureDetector(
                  onTap: () {
                    final url = tec.text;
                    if (url.isNotEmpty) {
                      final social = SocialsListEnum.fromUrl(url)?.displayName;
                      if (social != null) {
                        final channelSocials = provider.details.channelSocials;
                        channelSocials?.addAll({social: url});
                      }
                      provider.notify();
                      tec.clear();
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.greenAccent.shade200,
                    ),
                    child: Icon(Icons.done, color: Colors.white, size: 18),
                  ),
                ),
                hintText: 'Paste URL',
                hintStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: Colors.grey.shade500,
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.brown, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              maxLines: 1,
              controller: tec,
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              keyboardType: TextInputType.text,
            ),
            const SizedBox(height: 15),
            if (provider.details.channelSocials != null)
              ...List.generate(provider.details.channelSocials!.length, (
                index,
              ) {
                final social = SocialsListEnum.values.firstWhere(
                  (element) =>
                      element.displayName ==
                      provider.details.channelSocials?.keys.toList()[index],
                );
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.brown, width: 1.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Color(social.brandColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            social.displayName,
                            style: Theme.of(context).textTheme.headlineSmall!
                                .copyWith(color: Colors.white, fontSize: 14),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            provider.details.channelSocials!.remove(
                              social.displayName,
                            );
                            provider.notify();
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.redAccent.shade200,
                            ),
                            child: Icon(
                              Icons.clear,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
