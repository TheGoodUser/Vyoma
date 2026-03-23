import 'package:flutter/material.dart';
import 'package:vyoma/core/services/app_refresh.dart';

class NetConnErrorBottomSheet extends StatefulWidget {
  const NetConnErrorBottomSheet({super.key});

  @override
  State<NetConnErrorBottomSheet> createState() =>
      _NetConnErrorBottomSheetState();
}

class _NetConnErrorBottomSheetState extends State<NetConnErrorBottomSheet> {
  bool _isRefreshing = false;

  void _refresh() async {
    setState(() {
      _isRefreshing = true;
    });
    await AppRefresh.refresh(context);
    setState(() {
      _isRefreshing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.redAccent, width: 2),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            blurRadius: 1,
            spreadRadius: 0,
            offset: Offset(0, 2),
          ),
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            blurRadius: 2,
            spreadRadius: 0,
            offset: Offset(0, 4),
          ),
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            blurRadius: 4,
            spreadRadius: 0,
            offset: Offset(0, 8),
          ),
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            blurRadius: 8,
            spreadRadius: 0,
            offset: Offset(0, 16),
          ),
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.09),
            blurRadius: 16,
            spreadRadius: 0,
            offset: Offset(0, 32),
          ),
        ],
      ),
      margin: const EdgeInsets.all(50),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [
          // No internet connection
          Text(
            'No internet connection',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 16,
              color: Colors.black,
            ),
          ),

          // Try again button
          IconButton(
            style: IconButton.styleFrom(
              padding: const EdgeInsets.all(8),
              side: BorderSide(color: Colors.redAccent),
            ),
            onPressed: _refresh,
            icon: _isRefreshing
                ? SizedBox(
                    width: 25,
                    height: 25,
                    child: CircularProgressIndicator(color: Colors.redAccent),
                  )
                : Icon(Icons.refresh, color: Colors.redAccent),
          ),
        ],
      ),
    );
  }
}
