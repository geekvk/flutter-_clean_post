import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable{
  final String message;
  const Failure(this.message);

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class ServerFailure extends Failure{
  const ServerFailure(String message) : super(message);
}

class UnExpectedFailure extends Failure{
  const UnExpectedFailure(String message) : super(message);
}

class NetworkFailure extends Failure{
  const NetworkFailure(String message) : super(message);
}