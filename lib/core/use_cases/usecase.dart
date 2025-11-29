import 'package:clean_post_app/core/error/failure/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class UseCase<Type,Params>{
  Future<Either<Failure,Type>> call(Params params);
}

class NoParams{}