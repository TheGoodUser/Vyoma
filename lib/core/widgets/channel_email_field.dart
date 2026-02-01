import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/account_details_service.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ChannelEmailField extends StatefulWidget {
  const ChannelEmailField({super.key});

  @override
  State<ChannelEmailField> createState() => _ChannelEmailFieldState();
}

class _ChannelEmailFieldState extends State<ChannelEmailField> {
  late TextEditingController _channelEmailController;

  @override
  void initState() {
    super.initState();
    final channelEmail = context
        .read<AccDetailsMgmtProvider>()
        .details
        .channelEmail;
    _channelEmailController = TextEditingController(text: channelEmail);
  }

  @override
  void dispose() {
    _channelEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: 'Channel Email'),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.email_sharp, color: Colors.grey.shade500),
            hintText: 'Enter your channel email',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 2),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          maxLines: 1,
          controller: _channelEmailController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            provider.details.channelEmail = value;
          },
          validator: (value) {
            if (value != null) {
              if (value.isEmpty) {
                return "Email cannot be empty!";
              } else if (!value.contains('@') || !value.contains('.')) {
                return "Enter a valid email id!";
              }
            }
            return null;
          },
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 5),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: GestureDetector(
            onTap: () {
              String? email = AccountDetailsService.currentEmailAddress();
              _channelEmailController.text = email ?? "";
              if (email != null) {
                provider.details.channelEmail = email;
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.greenAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('Same as personal?', style: TextStyle(fontSize: 12)),
            ),
          ),
        ),
      ],
    );
  }
}
