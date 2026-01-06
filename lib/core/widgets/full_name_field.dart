import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class FullNameField extends StatefulWidget {
  const FullNameField({super.key});

  @override
  State<FullNameField> createState() => _FullNameFieldState();
}

class _FullNameFieldState extends State<FullNameField> {

  late TextEditingController _fullNameController;

  @override
  void initState() {
    super.initState();
    final initialName = context.read<AccDetailsMgmtProvider>().fullName;
    _fullNameController = TextEditingController(text: initialName);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: 'Full Name'),
        TextFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.person, color: Colors.grey.shade500,),
            hintText: 'Enter your full name',
            hintStyle: Theme.of(
              context,
            ).textTheme.headlineSmall!.copyWith(color: Colors.grey.shade500),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Colors.brown,
                width: 2
              ),
              borderRadius: BorderRadius.circular(15)
            )
          ),
          maxLines: 1,
          controller: _fullNameController,
          onTapOutside: (event) {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onChanged: (value) {
            provider.setFullName(value);
          },
          validator: (value) {
            if(value != null && value.isEmpty) {
              return "Name cannot be empty!";
            }
            return null;
          },
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w600
          ),
          keyboardType: TextInputType.text,
        ),
      ],
    );
  }
}

