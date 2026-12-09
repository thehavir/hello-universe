import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_universe/src/domain/entities/apods_error.dart';
import 'package:hello_universe/src/domain/fetch_apods_use_case.dart';
import 'package:hello_universe/src/presentation/apods_list/apods_list_data.dart';
import 'package:hello_universe/src/utils/persistent_cubit_state.dart';

typedef ApodsListState = PersistentCubitState<ApodsListData, ApodsError>;

class ApodsListCubit extends Cubit<ApodsListState> {
  ApodsListCubit({required this._fetchApodsUseCase})
    : super(const PersistentLoadingCubitState());

  final FetchApodsUseCase _fetchApodsUseCase;

  Future<void> fetchApods() async {
    final data = state.data;
    final apodPageKeys = data?.apodPageKeys;
    final lastPageKey = apodPageKeys?.last;
    final result = await _fetchApodsUseCase
        .execute(currentPageKey: lastPageKey)
        .run();

    final newState = result.match(
      state.toError,
      (apodPage) => state.toLoaded(
        ApodsListData(
          apodPages: [...?data?.apodPages, apodPage.apods.reversed.toList()],
          apodPageKeys: [...?apodPageKeys, apodPage.pageKey],
          // Todo: Move pagination logic to BE instead of calculating it in FE
          hasNextPage: !apodPage.pageKey.isLastPage,
        ),
      ),
    );
    emit(newState);
  }

  Future<void> refresh() {
    emit(state.toLoading());
    return fetchApods();
  }
}
