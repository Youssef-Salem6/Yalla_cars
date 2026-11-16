import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/marketplace_listing_entity.dart';
import '../../domain/usecases/get_listings_usecase.dart';
import 'marketplaces_state.dart';

class MarketplacesCubit extends Cubit<MarketplacesState> {
  final GetMarketplaceListingsUseCase _getListingsUseCase;

  MarketplacesCubit(this._getListingsUseCase)
      : super(const MarketplacesInitial());

  Future<void> loadListings(
    MarketplaceCategory category, {
    String? query,
  }) async {
    emit(const MarketplacesLoading());
    final result = await _getListingsUseCase(category: category, query: query);
    result.fold(
      (failure) => emit(MarketplacesError(failure.message)),
      (listings) => emit(
        MarketplacesLoaded(category: category, listings: listings),
      ),
    );
  }
}

