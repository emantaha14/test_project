import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/features/auth/signup/data/models/all_colleges_model.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/all_colleges_repo.dart';

class AllCollegesUseCase {
  AllCollegesRepo allCollegesRepo;

  AllCollegesUseCase({required this.allCollegesRepo});

  Future<Either<Failure, AllCollegesModel>> call() async {
    return await allCollegesRepo.getAllColleges();
  }
}
