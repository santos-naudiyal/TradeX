part of 'holdings_bloc.dart';

@freezed
abstract class HoldingsState with _$HoldingsState {
  const HoldingsState._();

  const factory HoldingsState({
    @Default(true) bool isLoading,
    @Default(<String, HoldingEntity>{})
    Map<String, HoldingEntity> holdingsBySymbol,
    @Default(<String>[]) List<String> orderedSymbols,
    @Default(PortfolioSummary.empty) PortfolioSummary summary,
    @Default(HoldingsSortOption.pnlDesc) HoldingsSortOption sortOption,
  }) = _HoldingsState;

  bool get isEmpty => holdingsBySymbol.isEmpty;
}
