import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:joy_bor/features/auth/domain/usecases/login_usecase.dart';
import 'package:joy_bor/features/auth/domain/usecases/register_usecase.dart';

import '../../../../../core/failure/failure_model.dart';

part 'auth_state.dart';
part 'auth_cubit.freezed.dart';


@injectable
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  AuthCubit(this._loginUseCase, this._registerUseCase) : super(const AuthState.initial());


  void login({required String email, required String password}) async {
    emit(const AuthState.loading());
    try {
      final request = await _loginUseCase.call(LoginUseCaseParams(email: email, password: password));
      emit(AuthState.success(request));
    } on FirebaseAuthException catch (e) {
      emit(AuthState.failure(Failure(message: e.message ?? "")));
    } catch(e){
      emit(AuthState.failure(Failure(message: e.toString())));
    }
  }

  void register({required String email, required String password, required String name}) async{
    try{
    emit(AuthState.loading());
      final request = await _registerUseCase.call(RegisterUseCaseParams(email: email, password: password, name: name));
      emit(AuthState.success(request));
    }on FirebaseAuthException catch(e){
      emit(AuthState.failure(Failure(message: e.message ?? "")));
    } catch(e){
      emit(AuthState.failure(Failure(message: e.toString())));
    }
  }
}
