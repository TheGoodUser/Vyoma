import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ChannelNameField extends StatefulWidget {
  const ChannelNameField({super.key});

  @override
  State<ChannelNameField> createState() => _ChannelNameFieldState();
}

class _ChannelNameFieldState extends State<ChannelNameField> {
  late TextEditingController _channelNameController;

  @override
  void initState() {
    super.initState();
    final channelName = context.read<AccDetailsMgmtProvider>().details.channelName;
    _channelNameController = TextEditingController(text: channelName);
  }

  @override
  void dispose() {
    _channelNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: 'Channel Name'),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(
              Icons.newspaper_outlined,
              color: Colors.grey.shade500,
            ),
            hintText: 'Enter your channel name',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 2),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          maxLines: 1,
          controller: _channelNameController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            provider.details.channelName = value;
          },
          validator: (value) {
            if (value != null && value.isEmpty) {
              return "Name cannot be empty!";
            }
            return null;
          },
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: TextInputType.text,
        ),
      ],
    );
  }
}
