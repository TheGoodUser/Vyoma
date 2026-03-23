import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/app_refresh.dart';
import 'package:vyoma/core/widgets/net_conn_error.dart';
import 'package:vyoma/features/home/on_app_exit.dart';
import 'package:vyoma/features/home/providers/bottom_navigation_provider.dart';
import 'package:vyoma/features/home/providers/net_conn_validator_provider.dart';
import 'package:vyoma/features/home/screens/account/screens/account_page.dart';
import 'package:vyoma/features/home/screens/dashboard/pages/dashboard_page.dart';
import 'package:vyoma/features/home/screens/editor/screens/editor.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Widget _iconBuilder({required Widget icon, bool isSelected = false}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: isSelected ? Color(0xFFF7A5A5) : null,
      ),
      child: icon,
    );
  }

  final Widget _dashboard = DashboardPage();
  final Widget _editor = Editor();
  final Widget _account = AccountPage();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await AppRefresh.refresh(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageIndexProvider = context.watch<BottomNavigationProvider>();

    final Map<BottomNavigationBarItem, Widget> pages = {
      BottomNavigationBarItem(
        icon: _iconBuilder(
          icon: Icon(Icons.dashboard_sharp),
          isSelected: pageIndexProvider.index == 0,
        ),
        label: 'Dashboard',
      ): _dashboard,
      BottomNavigationBarItem(
        icon: _iconBuilder(
          icon: Icon(Icons.note_alt_rounded),
          isSelected: pageIndexProvider.index == 1,
        ),
        label: 'Editor',
      ): _editor,
      BottomNavigationBarItem(
        icon: _iconBuilder(
          icon: Icon(Icons.person),
          isSelected: pageIndexProvider.index == 2,
        ),
        label: 'Account',
      ): _account,
    };

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          if (kDebugMode) {
            debugPrint('[HOME]: page tried to popped');
          }
        } else {
          await OnAppExit.call(context);
        }
      },
      child: Consumer<NetConnValidatorProvider>(
        builder: (context, connProvider, child) {
          return Scaffold(
            body: Stack(
              children: [
                pages.values.toList()[pageIndexProvider.index],
                if (!connProvider.connected)
                  Align(
                    alignment: Alignment.topCenter,
                    child: NetConnErrorBottomSheet(),
                  ),
              ],
            ),
            bottomNavigationBar: Theme(
              data: Theme.of(context).copyWith(
                splashColor: Color(0xFFFFE8CD),
                highlightColor: Colors.transparent,
              ),
              child: BottomNavigationBar(
                currentIndex: pageIndexProvider.index,
                onTap: (int index) {
                  pageIndexProvider.updateIndex(index);
                },
                backgroundColor: Color(0xFFEDFFF0),
                elevation: 2,
                selectedLabelStyle: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(fontSize: 10, fontWeight: FontWeight.w500),
                unselectedLabelStyle: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(fontSize: 10, fontWeight: FontWeight.w500),
                items: pages.keys.toList(),
              ),
            ),
          );
        },
      ),
    );
  }
}
