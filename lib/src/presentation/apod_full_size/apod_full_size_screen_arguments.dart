import 'package:equatable/equatable.dart';

final class ApodFullSizeScreenArguments extends Equatable {
  const ApodFullSizeScreenArguments({required this.url, required this.date});

  final String url;
  final DateTime date;

  @override
  List<Object?> get props => [url, date];
}
