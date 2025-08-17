import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:joy_bor/core/services/local_storage.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(const SplashState.loading());

  final isOnboarding = StorageRepository.getBool(keyOfValue: "onboarding") ?? false;
  void init() async{
    emit(const SplashState.loading());
    await Future.delayed(Duration(seconds: 2));
    if(!isOnboarding){
      emit(SplashState.onboarding());
    } else {
      final user = FirebaseAuth.instance.currentUser;
      if(user == null){
        emit(SplashState.auth());
      } else {
        emit(SplashState.main());
      }
    }
  }

  void skipOnboarding() {
    StorageRepository.setBool(key: "onboarding", value: true);
    emit(SplashState.auth());
  }

  void main() {
    emit(SplashState.main());
  }
}
