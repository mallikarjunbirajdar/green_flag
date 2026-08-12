import 'package:bloc/bloc.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterState(counterValue: 0)) {
    on<IncrementCounter>((event, emit) {
      emit(CounterState(counterValue: state.counterValue + 1));
    });
    
    on<DecrementCounter>((event, emit) {
      emit(CounterState(counterValue: state.counterValue - 1));
    });

    on<ClearCounter>((event, emit) {
      emit(const CounterState(counterValue: 0));
    });
  }
}
