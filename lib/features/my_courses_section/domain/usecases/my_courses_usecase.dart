import 'package:dartz/dartz.dart';
import 'package:pop_course/features/my_courses_section/domain/repositories/my_courses_repo.dart';

import '../../../../core/helper/error_handler/failures.dart';
import '../../data/models/my_courses_model.dart';

class MyCoursesUseCase {
  final MyCoursesRepo myCoursesRepo;

  MyCoursesUseCase({required this.myCoursesRepo});

  Future<Either<Failure, MyCoursesModel>> call() async {
    return await myCoursesRepo.getMyCourses();
  }
}
