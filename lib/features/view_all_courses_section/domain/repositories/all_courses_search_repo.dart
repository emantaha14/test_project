import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_search_model.dart';

abstract class AllCoursesSearchRepo {
  Future<Either<Failure, AllCoursesSearchModel>> searchAllCourses(String allCoursesSearchQuery);
}
