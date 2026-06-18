import 'package:dartz/dartz.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../data/models/all_courses_model.dart';
import '../repositories/all_courses_repo.dart';

class AllCoursesUseCase {
  final AllCoursesRepo allCoursesRepo;

  AllCoursesUseCase({required this.allCoursesRepo});

  Future<Either<Failure, AllCoursesModel>> call() async {
    return await allCoursesRepo.getAllCourses();
  }
}
