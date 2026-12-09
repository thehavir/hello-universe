import 'package:equatable/equatable.dart';

abstract class PageKey<T> {}

final class ApodsPageKey extends Equatable implements PageKey<DateTime> {
  const ApodsPageKey({
    required this.startDate,
    required this.endDate,
    required this.isLastPage,
  });

  final DateTime startDate;
  final DateTime endDate;
  final bool isLastPage;

  @override
  List<Object?> get props => [startDate, endDate, isLastPage];
}
