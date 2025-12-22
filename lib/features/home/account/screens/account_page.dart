import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // profile picture
          Container(
            height: 150,
            width: 150,
            decoration: BoxDecoration(shape: BoxShape.circle),
            child: Image.network(
              "https://www.marcandangel.com/images/9-not-need-happy.jpg",
            ),
          ),

          // sections:-
          // Profile (Name, email, mobile)
          // Members (Add, remove)
          // Channel (Analytics, Manage)
          // Contact

          // Logout

          // Copyright
        ],
      ),
    );
  }
}
