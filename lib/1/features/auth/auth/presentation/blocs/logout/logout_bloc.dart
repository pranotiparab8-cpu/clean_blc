import 'package:flutter_bloc/flutter_bloc.dart';
import 'logout_event.dart';
import 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  LogoutBloc() : super(LogoutInitial()) {
    on<LogoutPressed>((event, emit) async {
      emit(LogoutLoading());
      try {
        await Future.delayed(const Duration(seconds: 1));
        emit(LogoutSuccess());
      } catch (_) {
        emit(LogoutError());
      }
    });
  }
}