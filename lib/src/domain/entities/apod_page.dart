import 'package:equatable/equatable.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:hello_universe/src/domain/entities/apods_page_key.dart';

final class ApodPage extends Equatable {
  const ApodPage({required this.apods, required this.pageKey});

  final List<Apod> apods;
  final ApodsPageKey pageKey;

  @override
  List<Object?> get props => [apods, pageKey];
}
