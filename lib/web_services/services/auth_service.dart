

import 'package:tickupscan/models/Request/refresh_token_request.dart';
import 'package:tickupscan/models/Request/update_password_request.dart';
import 'package:tickupscan/models/Request/update_user_password_forget_request.dart';
import 'package:tickupscan/models/auth_data.dart';
import 'package:tickupscan/models/scanneur_connected.dart';

abstract class AuthService {
  Future<AuthData?> login(String login, String password);
  Future<ScanneurConnected> getScannerConnected(String refScanneur);

  Future<void> updatePassword(UpdatePasswordRequest updatePasswordRequest);

  Future<void> resetPassword(UpdateUserPasswordForgetRequest updateUserPasswordForgeRequest,);

  Future<AuthData> refreshToken(RefreshTokenRequest refreshTokenRequest);
}
