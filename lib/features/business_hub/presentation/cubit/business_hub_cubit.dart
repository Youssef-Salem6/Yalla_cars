import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_merchant_branches_usecase.dart';
import 'business_hub_state.dart';

class BusinessHubCubit extends Cubit<BusinessHubState> {
  final GetMerchantBranchesUseCase _getMerchantBranchesUseCase;

  BusinessHubCubit(this._getMerchantBranchesUseCase)
      : super(const BusinessHubInitial());

  Future<void> loadBranches() async {
    emit(const BusinessHubLoading());
    final result = await _getMerchantBranchesUseCase();
    result.fold(
      (failure) => emit(BusinessHubError(failure.message)),
      (branches) => emit(BusinessHubLoaded(branches)),
    );
  }
}

