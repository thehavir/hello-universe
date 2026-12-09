import 'package:equatable/equatable.dart';

final class ApodsError extends Equatable {
  const ApodsError(this.error, this.stackTrace);

  final Object error;
  final StackTrace stackTrace;

  @override
  List<Object?> get props => [error, stackTrace];
}
