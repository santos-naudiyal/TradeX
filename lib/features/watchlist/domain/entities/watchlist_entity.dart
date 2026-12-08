import 'package:freezed_annotation/freezed_annotation.dart';

part 'watchlist_entity.freezed.dart';

@freezed
abstract class WatchlistEntity with _$WatchlistEntity {
  const WatchlistEntity._();

  const factory WatchlistEntity({
    required int id,
    required String name,
    required List<String> symbols,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _WatchlistEntity;

  int get stockCount => symbols.length;
  bool get isEmpty => symbols.isEmpty;
}
