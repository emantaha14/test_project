import 'package:dartz/dartz.dart';
import 'package:pop_course/features/view_all_courses_section/data/models/all_courses_search_model.dart';
import 'package:pop_course/features/view_all_courses_section/domain/repositories/all_courses_search_repo.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../../data/models/all_courses_model.dart';
import '../repositories/all_courses_repo.dart';

class AllCoursesSearchUseCase {
  final AllCoursesSearchRepo allCoursesSearchRepo;

  AllCoursesSearchUseCase({required this.allCoursesSearchRepo});

  Future<Either<Failure, AllCoursesSearchModel>> call(String allCoursesSearchQuery) async {
    return await allCoursesSearchRepo.searchAllCourses(allCoursesSearchQuery);
  }
}
