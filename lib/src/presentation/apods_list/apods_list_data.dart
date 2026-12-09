import 'package:equatable/equatable.dart';
import 'package:hello_universe/src/domain/entities/apod.dart';
import 'package:hello_universe/src/domain/entities/apods_page_key.dart';

final class ApodsListData extends Equatable {
  const ApodsListData({
    required this.apodPages,
    required this.apodPageKeys,
    required this.hasNextPage,
  });

  final List<List<Apod>> apodPages;
  final List<ApodsPageKey> apodPageKeys;
  final bool hasNextPage;

  @override
  List<Object?> get props => [apodPages, apodPageKeys, hasNextPage];
}
