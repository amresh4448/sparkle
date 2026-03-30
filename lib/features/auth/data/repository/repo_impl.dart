import 'package:sparkle/features/auth/data/datasource/remote_data_source.dart';
import 'package:sparkle/features/auth/data/repository/auth_repo.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> createAccount({
    required String email,
    required String password,
    required String fullName,
    required DateTime dateOfBirth,
    required String bloodGroup,
    required String allergies,
  }) {
    return remoteDataSource.createAccount(
      email: email,
      password: password,
      fullName: fullName,
      dateOfBirth: dateOfBirth,
      bloodGroup: bloodGroup,
      allergies: allergies,
    );
  }

  @override
  Future<void> login({required String email, required String password}) {
    return remoteDataSource.login(email: email, password: password);
  }
}
