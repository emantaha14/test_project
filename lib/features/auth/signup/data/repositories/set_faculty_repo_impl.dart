import 'package:dartz/dartz.dart';
import 'package:pop_course/core/helper/error_handler/failures.dart';
import 'package:pop_course/core/helper/network/network_info.dart';
import 'package:pop_course/features/auth/signup/data/data_sources/set_faculty_data_sources.dart';
import 'package:pop_course/features/auth/signup/data/models/set_faculty_model.dart';
import 'package:pop_course/features/auth/signup/domain/repositories/set_faculty_repo.dart';
import '../../../../../core/helper/error_handler/error_handler.dart';

class SetFacultyRepoImpl implements SetFacultyRepo {
  SetFacultyDataSources setFacultyDataSources;
  NetworkInfo networkInfo;

  SetFacultyRepoImpl(
      {required this.setFacultyDataSources, required this.networkInfo});

  @override
  Future<Either<Failure, SetFacultyModel>> setFaculty(String id) async {

      try {
        final response = await setFacultyDataSources.setFaculty(id);
        if (response.success == ApiInternalStatus.SUCCESS) {
          return Right(response);
        } else {
          return Left(Failure(
              response.errorCode!, response.error ?? ResponseMessage.DEFAULT));
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    }
  }

