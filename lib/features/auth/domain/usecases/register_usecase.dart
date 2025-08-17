import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:joy_bor/core/usecase/use_case.dart';

import '../repositories/auth_repository.dart';

@injectable
class RegisterUseCase
    implements UseCase<UserCredential, RegisterUseCaseParams> {
  final AuthRepository _authRepository;

  RegisterUseCase(this._authRepository);

  @override
  Future<UserCredential> call(RegisterUseCaseParams params) {
    return _authRepository.register(
      email: params.email,
      password: params.password,
      name: params.name,
    );
  }
}

class RegisterUseCaseParams {
  final String email;
  final String password;
  final String name;

  RegisterUseCaseParams({
    required this.email,
    required this.password,
    required this.name,
  });
}
