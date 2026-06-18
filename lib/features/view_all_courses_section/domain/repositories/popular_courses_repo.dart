import 'package:dartz/dartz.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/popular_courses_model.dart';

import '../../../../core/helper/error_handler/failures.dart';

abstract class PopularCoursesRepo {
  Future<Either<Failure, PopularCoursesModel>> getPopularCourses();
}
