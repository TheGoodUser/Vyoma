import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ChannelRegNoField extends StatefulWidget {
  const ChannelRegNoField({super.key});

  @override
  State<ChannelRegNoField> createState() => _ChannelRegNoFieldState();
}

class _ChannelRegNoFieldState extends State<ChannelRegNoField> {
  late TextEditingController _channelRegNoController;

  @override
  void initState() {
    super.initState();
    final registrationNo = context
        .read<AccDetailsMgmtProvider>()
        .details
        .registrationNo;
    _channelRegNoController = TextEditingController(text: registrationNo);
  }

  @override
  void dispose() {
    _channelRegNoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: 'Channel Registration No.'),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.app_registration, color: Colors.grey.shade500),
            hintText: 'Enter your registration no.',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 2),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          maxLines: 1,
          controller: _channelRegNoController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            provider.details.registrationNo = value;
          },
          validator: (value) {
            if (value != null) {
              if (value.isEmpty) {
                return "Number cannot be empty!";
              }
            }
            return null;
          },
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: TextInputType.text,
        ),
        const SizedBox(height: 5),
        // Join the channel
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: GestureDetector(
            onTap: () {},
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.lightBlueAccent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Wanna join a channel?',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
