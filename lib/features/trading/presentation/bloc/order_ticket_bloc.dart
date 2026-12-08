import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tradex/core/constants/app_constants.dart';
import 'package:tradex/core/constants/stock_master.dart';
import 'package:tradex/core/errors/app_exception.dart';
import 'package:tradex/core/money/money.dart';
import 'package:tradex/features/holdings/domain/entities/holding_entity.dart';
import 'package:tradex/features/holdings/domain/repositories/holdings_repository.dart';
import 'package:tradex/features/market/domain/entities/stock_quote.dart';
import 'package:tradex/features/market/domain/repositories/market_repository.dart';
import 'package:tradex/features/orders/domain/entities/order_entity.dart';
import 'package:tradex/features/trading/domain/entities/trade_confirmation.dart';
import 'package:tradex/features/trading/domain/entities/trade_request.dart';
import 'package:tradex/features/trading/domain/services/trading_service.dart';
import 'package:tradex/features/wallet/domain/repositories/wallet_repository.dart';

part 'order_ticket_bloc.freezed.dart';
part 'order_ticket_event.dart';
part 'order_ticket_state.dart';

class OrderTicketBloc extends Bloc<OrderTicketEvent, OrderTicketState> {
  OrderTicketBloc({
    required MarketRepository marketRepository,
    required WalletRepository walletRepository,
    required HoldingsRepository holdingsRepository,
    required TradingService tradingService,
    String initialSymbol = 'RELIANCE',
    OrderSide initialSide = OrderSide.buy,
  }) : _marketRepository = marketRepository,
       _walletRepository = walletRepository,
       _holdingsRepository = holdingsRepository,
       _tradingService = tradingService,
       super(
         _buildInitialState(
           marketRepository: marketRepository,
           symbol: initialSymbol,
           side: initialSide,
         ),
       ) {
    on<OrderTicketStarted>(_onStarted);
    on<OrderTicketSymbolChanged>(_onSymbolChanged);
    on<OrderTicketSideChanged>(_onSideChanged);
    on<OrderTicketQuantityChanged>(_onQuantityChanged);
    on<OrderTicketQuantityIncremented>(_onIncremented);
    on<OrderTicketQuantityDecremented>(_onDecremented);
    on<_OrderTicketQuoteUpdated>(_onQuoteUpdated);
    on<_OrderTicketWalletUpdated>(_onWalletUpdated);
    on<_OrderTicketHoldingsUpdated>(_onHoldingsUpdated);
    on<OrderTicketSubmitted>(_onSubmitted);
    on<OrderTicketConfirmationConsumed>(_onConfirmationConsumed);
  }

  final MarketRepository _marketRepository;
  final WalletRepository _walletRepository;
  final HoldingsRepository _holdingsRepository;
  final TradingService _tradingService;

  StreamSubscription<StockQuote>? _quoteSubscription;
  StreamSubscription<int>? _walletSubscription;
  StreamSubscription<List<HoldingEntity>>? _holdingsSubscription;
  Map<String, HoldingEntity> _holdingsBySymbol = const {};

  static OrderTicketState _buildInitialState({
    required MarketRepository marketRepository,
    required String symbol,
    required OrderSide side,
  }) {
    final validSymbol = StockMaster.isSupported(symbol)
        ? symbol.trim().toUpperCase()
        : StockMaster.symbols.first;
    final quote = marketRepository.getQuote(validSymbol);
    return OrderTicketState(
      quote: quote,
      side: side,
      quantityInput: '1',
      parsedQuantity: 1,
      walletBalancePaise: AppConstants.defaultInitialWalletPaise,
      availableHoldingsQuantity: 0,
    );
  }

  Future<void> _onStarted(
    OrderTicketStarted event,
    Emitter<OrderTicketState> emit,
  ) async {
    await _quoteSubscription?.cancel();
    await _walletSubscription?.cancel();
    await _holdingsSubscription?.cancel();

    final validSymbol = StockMaster.isSupported(event.symbol)
        ? event.symbol.trim().toUpperCase()
        : StockMaster.symbols.first;

    final balance = await _walletRepository.getBalancePaise();
    final holdings = await _holdingsRepository.getHoldings();
    _holdingsBySymbol = {for (final h in holdings) h.symbol: h};

    final quote = _marketRepository.getQuote(validSymbol);
    final availableQty = _holdingsBySymbol[validSymbol]?.quantity ?? 0;

    emit(
      _validatedState(
        state.copyWith(
          quote: quote,
          side: event.side,
          walletBalancePaise: balance,
          availableHoldingsQuantity: availableQty,
          submissionError: null,
        ),
      ),
    );

    _quoteSubscription = _marketRepository.quoteUpdates.listen((q) {
      if (!isClosed && q.symbol == state.quote.symbol) {
        add(OrderTicketEvent.quoteUpdated(q));
      }
    });

    _walletSubscription = _walletRepository.watchBalancePaise().listen((b) {
      if (!isClosed) {
        add(OrderTicketEvent.walletUpdated(b));
      }
    });

    _holdingsSubscription = _holdingsRepository.watchHoldings().listen((list) {
      if (!isClosed) {
        add(OrderTicketEvent.holdingsUpdated(list));
      }
    });
  }

  void _onSymbolChanged(
    OrderTicketSymbolChanged event,
    Emitter<OrderTicketState> emit,
  ) {
    final stock = StockMaster.requireBySymbol(event.symbol);
    final quote = _marketRepository.getQuote(stock.symbol);
    final availableQty = _holdingsBySymbol[stock.symbol]?.quantity ?? 0;

    emit(
      _validatedState(
        state.copyWith(
          quote: quote,
          availableHoldingsQuantity: availableQty,
          submissionError: null,
        ),
      ),
    );
  }

  void _onSideChanged(
    OrderTicketSideChanged event,
    Emitter<OrderTicketState> emit,
  ) {
    emit(
      _validatedState(
        state.copyWith(
          side: event.side,
          submissionError: null,
        ),
      ),
    );
  }

  void _onQuantityChanged(
    OrderTicketQuantityChanged event,
    Emitter<OrderTicketState> emit,
  ) {
    emit(
      _validatedState(
        state.copyWith(
          quantityInput: event.input,
          submissionError: null,
        ),
      ),
    );
  }

  void _onIncremented(
    OrderTicketQuantityIncremented event,
    Emitter<OrderTicketState> emit,
  ) {
    final current = state.parsedQuantity;
    final next = (current == null || current <= 0) ? 1 : current + 1;
    emit(
      _validatedState(
        state.copyWith(
          quantityInput: next.toString(),
          submissionError: null,
        ),
      ),
    );
  }

  void _onDecremented(
    OrderTicketQuantityDecremented event,
    Emitter<OrderTicketState> emit,
  ) {
    final current = state.parsedQuantity;
    final next = (current == null || current <= 1) ? 1 : current - 1;
    emit(
      _validatedState(
        state.copyWith(
          quantityInput: next.toString(),
          submissionError: null,
        ),
      ),
    );
  }

  void _onQuoteUpdated(
    _OrderTicketQuoteUpdated event,
    Emitter<OrderTicketState> emit,
  ) {
    emit(_validatedState(state.copyWith(quote: event.quote)));
  }

  void _onWalletUpdated(
    _OrderTicketWalletUpdated event,
    Emitter<OrderTicketState> emit,
  ) {
    emit(
      _validatedState(
        state.copyWith(walletBalancePaise: event.balancePaise),
      ),
    );
  }

  void _onHoldingsUpdated(
    _OrderTicketHoldingsUpdated event,
    Emitter<OrderTicketState> emit,
  ) {
    _holdingsBySymbol = {for (final h in event.holdings) h.symbol: h};
    final availableQty = _holdingsBySymbol[state.quote.symbol]?.quantity ?? 0;
    emit(
      _validatedState(
        state.copyWith(availableHoldingsQuantity: availableQty),
      ),
    );
  }

  Future<void> _onSubmitted(
    OrderTicketSubmitted event,
    Emitter<OrderTicketState> emit,
  ) async {
    final validated = _validatedState(state);
    if (!validated.canSubmit) {
      emit(validated);
      return;
    }

    // Capture a single immutable LTP snapshot at submission time.
    final executionPriceSnapshotPaise = validated.quote.ltpPaise;
    final quantity = validated.parsedQuantity!;

    emit(
      validated.copyWith(
        isSubmitting: true,
        submissionError: null,
        confirmation: null,
      ),
    );

    try {
      final confirmation = await _tradingService.executeOrder(
        TradeRequest(
          symbol: validated.quote.symbol,
          side: validated.side,
          quantity: quantity,
          executionPricePaise: executionPriceSnapshotPaise,
        ),
      );
      emit(
        state.copyWith(
          isSubmitting: false,
          confirmation: confirmation,
          submissionError: null,
        ),
      );
    } on AppException catch (e) {
      emit(
        state.copyWith(
          isSubmitting: false,
          submissionError: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isSubmitting: false,
          submissionError: 'Unable to execute order. Please try again.',
        ),
      );
    }
  }

  void _onConfirmationConsumed(
    OrderTicketConfirmationConsumed event,
    Emitter<OrderTicketState> emit,
  ) {
    emit(state.copyWith(confirmation: null));
  }

  OrderTicketState _validatedState(OrderTicketState raw) {
    final trimmed = raw.quantityInput.trim();
    if (trimmed.isEmpty) {
      return raw.copyWith(
        parsedQuantity: null,
        validationError: 'Enter a whole-number quantity.',
      );
    }

    if (trimmed.contains('.') || trimmed.contains(',')) {
      return raw.copyWith(
        parsedQuantity: null,
        validationError: 'Fractional quantities are not allowed.',
      );
    }

    final parsed = int.tryParse(trimmed);
    if (parsed == null) {
      return raw.copyWith(
        parsedQuantity: null,
        validationError: 'Enter digits only for share quantity.',
      );
    }

    if (parsed < 0) {
      return raw.copyWith(
        parsedQuantity: parsed,
        validationError: 'Quantity cannot be negative.',
      );
    }

    if (parsed == 0) {
      return raw.copyWith(
        parsedQuantity: 0,
        validationError: 'Quantity must be at least 1 share.',
      );
    }

    if (raw.side == OrderSide.buy) {
      final projected = parsed * raw.quote.ltpPaise;
      if (projected > raw.walletBalancePaise) {
        return raw.copyWith(
          parsedQuantity: parsed,
          validationError:
              'Insufficient wallet balance. Need ${Money(projected).format()}, '
              'available ${Money(raw.walletBalancePaise).format()}.',
        );
      }
    } else {
      if (parsed > raw.availableHoldingsQuantity) {
        if (raw.availableHoldingsQuantity == 0) {
          return raw.copyWith(
            parsedQuantity: parsed,
            validationError:
                'You do not hold any shares of ${raw.quote.symbol} to sell.',
          );
        }
        return raw.copyWith(
          parsedQuantity: parsed,
          validationError:
              'Sell quantity exceeds available holdings '
              '(${raw.availableHoldingsQuantity} shares).',
        );
      }
    }

    return raw.copyWith(
      parsedQuantity: parsed,
      validationError: null,
    );
  }

  @override
  Future<void> close() async {
    await _quoteSubscription?.cancel();
    await _walletSubscription?.cancel();
    await _holdingsSubscription?.cancel();
    return super.close();
  }
}
