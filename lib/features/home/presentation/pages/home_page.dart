import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pop_course/features/home/presentation/pages/account_page.dart';
import 'package:pop_course/features/home/presentation/pages/courses_page.dart';
import 'package:pop_course/features/home/presentation/pages/explore_page.dart';
import '../../../../config/constants/assets_manager.dart';
import '../../../../config/constants/strings_manager.dart';
import '../../../../config/theme/color_manager.dart';
import '../cubit/page_index_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<StatefulWidget> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  int _currentPage = 0;
  List<int> pageKeys = [0, 1, 2];
  final Map<int, GlobalKey<NavigatorState>> _navigatorKeys = {
    0: GlobalKey<NavigatorState>(),
    1: GlobalKey<NavigatorState>(),
    2: GlobalKey<NavigatorState>(),
  };

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PageIndexCubit(),
      child: WillPopScope(
        onWillPop: () async {
          final isFirstRouteInCurrentTab =
              !await _navigatorKeys[_currentPage]!.currentState!.maybePop();
          if (isFirstRouteInCurrentTab) {
            if (_currentPage != 0) {
              context.read<PageIndexCubit>().setPage(0);
              return false;
            }
          }
          return isFirstRouteInCurrentTab;
        },
        child: BlocBuilder<PageIndexCubit, int>(
          builder: (context, selectedIndex) {
            _currentPage = selectedIndex;
            return Scaffold(
              body: Stack(
                children: <Widget>[
                  _buildOffstageNavigator(0),
                  _buildOffstageNavigator(1),
                  _buildOffstageNavigator(2),
                ],
              ),
              bottomNavigationBar: Container(
                height: 95.h,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 5.r,
                      offset: const Offset(0, -1),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  selectedLabelStyle: TextStyle(color: ColorManager.primary),
                  selectedItemColor: ColorManager.primary,
                  backgroundColor: Colors.white,
                  elevation: 20,
                  onTap: (int index) {
                    _selectTab(pageKeys[index], index);
                    context.read<PageIndexCubit>().setPage(index);
                  },
                  currentIndex: selectedIndex,
                  items: [
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          ImageAssets.exploreIcon,
                          color: _currentPage == 0
                              ? ColorManager.primary
                              : ColorManager.midGrey,
                        ),
                      ),
                      label: AppStrings.explore,
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          ImageAssets.playIcon,
                          color: _currentPage == 1
                              ? ColorManager.primary
                              : ColorManager.midGrey,
                        ),
                      ),
                      label: AppStrings.courses,
                    ),
                    BottomNavigationBarItem(
                      icon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SvgPicture.asset(
                          ImageAssets.personIcon,
                          color: _currentPage == 2
                              ? ColorManager.primary
                              : ColorManager.midGrey,
                        ),
                      ),
                      label: AppStrings.account,
                    ),
                  ],
                  type: BottomNavigationBarType.fixed,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _selectTab(int tabItem, int index) {
    if (tabItem == _currentPage) {
      _navigatorKeys[tabItem]!.currentState!.popUntil((route) => route.isFirst);
    } else {
      setState(() {
        _currentPage = pageKeys[index];
      });
    }
  }

  Widget _buildOffstageNavigator(int tabItem) {
    return Offstage(
      offstage: _currentPage != tabItem,
      child: TabNavigator(
        navigatorKey: _navigatorKeys[tabItem]!,
        tabItem: tabItem,
      ),
    );
  }
}

class TabNavigator extends StatelessWidget {
  const TabNavigator(
      {super.key, required this.navigatorKey, required this.tabItem});

  final GlobalKey<NavigatorState> navigatorKey;
  final int tabItem;

  @override
  Widget build(BuildContext context) {
    late Widget child;
    if (tabItem == 0) {
      child = const ExplorePage();
    } else if (tabItem == 1) {
      child = const CoursesPage();
    } else if (tabItem == 2) {
      child = const AccountPage();
    }

    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (routeSettings) {
        return MaterialPageRoute(builder: (context) => child);
      },
    );
  }
}
