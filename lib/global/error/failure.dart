import 'package:equatable/equatable.dart';



abstract class Failure extends Equatable {

  final String message;

  const Failure(this.message);



  @override

  List<Object> get props => [message];

}

class Errors extends Failure {
  const Errors({required String message}) : super(message);
}
class ApiCallFailure extends Failure {

  const ApiCallFailure({required String message}) : super(message);

}
class ServerFailure extends Failure {

  const ServerFailure({required String message}) : super(message);

}



class ConnectionFailure extends Failure {

  const ConnectionFailure({required String message}) : super(message);

}



class DatabaseFailure extends Failure {

  const DatabaseFailure({required String message}) : super(message);

}