import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pop_course/features/home/presentation/cubit/index_cubit.dart';
import '../../../../config/routing/routes_manager.dart';
import '../../widgets/courses_appbar.dart';
import '../../../view_all_courses_section/presentation/pages/all_courses_page.dart';
import '../../../my_courses_section/presentation/pages/my_courses_page.dart';

class CoursesPage extends StatefulWidget {
  final int initialIndex;
  final String initialRoute;

  const CoursesPage(
      {super.key,
      this.initialIndex = 0,
      this.initialRoute = Routes.myCoursesRoute});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<int, GlobalKey<NavigatorState>> _navigatorKeys = {
    0: GlobalKey<NavigatorState>(),
    1: GlobalKey<NavigatorState>(),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
        length: 2, vsync: this, initialIndex: widget.initialIndex);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IndexCubit, int>(
      builder: (context, index) {
        if (_tabController.index != index) {
          _tabController.index = index;
        }

        return WillPopScope(
          onWillPop: () async {
            if (_navigatorKeys[_tabController.index]?.currentState?.canPop() ==
                true) {
              _navigatorKeys[_tabController.index]?.currentState?.pop();
              return false;
            } else if (_tabController.index != 0) {
              _tabController.index = 0;
              return false;
            } else {
              return true;
            }
          },
          child: Scaffold(
            appBar: CoursesAppBar(tabController: _tabController),
            body: TabBarView(
              controller: _tabController,
              children: const [
                // Navigator(
                //   key: _navigatorKeys[0],
                //   onGenerateRoute: (settings) {
                //     return MaterialPageRoute(
                //       builder: (_) => const MyCoursesPage(),
                //     );
                //   },
                // ),
                // Navigator(
                //   key: _navigatorKeys[1],
                //   onGenerateRoute: (settings) {
                //     switch (settings.name) {
                //       case Routes.collegeYearsRoute:
                //         return MaterialPageRoute(
                //           builder: (_) => const CollegeYearsPage(),
                //         );
                //       case Routes.yearCoursesRoute:
                //         return MaterialPageRoute(
                //           builder: (_) => const YearCoursesPage(),
                //         );
                //       default:
                //         return MaterialPageRoute(
                //           builder: (_) => const AllCoursesPage(),
                //         );
                //     }
                //   },
                // ),
                MyCoursesPage(),

                AllCoursesPage(),
              ],
            ),
          ),
        );
      },
    );
  }
}
