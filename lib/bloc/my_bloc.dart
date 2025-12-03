import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playground_bloc/bloc/my_event.dart';
import 'package:playground_bloc/bloc/my_state.dart';
import 'package:playground_bloc/data/repository.dart';

class MyBloc extends Bloc<MyEvent, MyState> {
  final Repository repository;

  MyBloc({required this.repository})
      : super(MyState(products: [], state: MyStateNow.init)) {
    on<LoadProducts>((event, emit) async {
      emit(state.copyWith(state: MyStateNow.loading));

      try {
        final list = await repository.getProductByPageRaw(event.page);

        emit(
          state.copyWith(
            state: MyStateNow.success,
            products: [
              ...state.products,
              ...list,
            ],
          ),
        );
      } catch (e) {
        emit(state.copyWith(state: MyStateNow.init));
      }
    });
  }
}
