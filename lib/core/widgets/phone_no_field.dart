import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class PhoneNoField extends StatefulWidget {
  const PhoneNoField({super.key});

  @override
  State<PhoneNoField> createState() => _PhoneNoFieldState();
}

class _PhoneNoFieldState extends State<PhoneNoField> {
  late TextEditingController _phoneNoController;

  @override
  void initState() {
    super.initState();
    final phoneNo = context.read<AccDetailsMgmtProvider>().details.phone;
    _phoneNoController = TextEditingController(text: phoneNo);
  }

  @override
  void dispose() {
    _phoneNoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: 'Phone No.'),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.call, color: Colors.grey.shade500),
            hintText: 'Enter your phone no.',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 2),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          maxLines: 1,
          controller: _phoneNoController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (phoneNo) {
            provider.details.phone = phoneNo;
          },
          validator: (value) {
            if (value != null) {
              if (value.isEmpty) {
                return "Phone no. cannot be empty!";
              } else if (value.length != 10) {
                return "Enter 10 digits!";
              }
            }
            return null;
          },
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          keyboardType: TextInputType.number,
        ),
      ],
    );
  }
}
