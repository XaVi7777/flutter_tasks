import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class DiscountEvent {
  const DiscountEvent();
}

class DiscountPriceChanged extends DiscountEvent {
  const DiscountPriceChanged(this.value);
  final String value;
}

class DiscountPercentChanged extends DiscountEvent {
  const DiscountPercentChanged(this.value);
  final String value;
}

class DiscountState extends Equatable {
  const DiscountState({required this.price, required this.percent});

  final double price;
  final double percent;

  double get finalPrice => price - percent;

  @override
  List<Object?> get props => [price, percent];
}

class DiscountBloc extends Bloc<DiscountEvent, DiscountState> {
  DiscountBloc() : super(const DiscountState(price: 0, percent: 0)) {
    on<DiscountPriceChanged>((event, emit) {
      emit(DiscountState(
        price: double.tryParse(event.value.replaceAll(',', '.')) ?? 0,
        percent: state.percent,
      ));
    });
    on<DiscountPercentChanged>((event, emit) {
      emit(DiscountState(
        price: state.price,
        percent: double.tryParse(event.value.replaceAll(',', '.')) ?? 0,
      ));
    });
  }
}
