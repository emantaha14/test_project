import 'package:dartz/dartz.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import '../../../../core/helper/error_handler/failures.dart';
import '../repositories/full_course_by_id_repo.dart';

class FullCourseByIdUseCase {
  final FullCourseByIdRepo fullCourseByIdRepo;

  FullCourseByIdUseCase({required this.fullCourseByIdRepo});

  Future<Either<Failure, FullCourseByIdModel>> call(
      {required String id}) async {
    return await fullCourseByIdRepo.getCourseById(id);
  }
}
