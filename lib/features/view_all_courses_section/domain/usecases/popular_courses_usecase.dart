import 'package:dartz/dartz.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/popular_courses_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/popular_courses_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';


class PopularCoursesUseCase {
  final PopularCoursesRepo popularCoursesRepo;

  PopularCoursesUseCase({required this.popularCoursesRepo});

  Future<Either<Failure, PopularCoursesModel>> call() async {
    return await popularCoursesRepo.getPopularCourses();
  }
}
