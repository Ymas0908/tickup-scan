

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:tickupscan/models/Request/update_password_request.dart';
import 'package:tickupscan/models/Request/update_user_password_forget_request.dart';
import 'package:tickupscan/models/Request/scanneur_request.dart';
import 'package:tickupscan/models/auth_data.dart';
import 'package:tickupscan/models/scanneur_connected.dart';
import 'package:tickupscan/ressources/utils/log_config.dart';
import 'package:tickupscan/web_services/implementations/authentification/auth_service_impl.dart';
import 'package:tickupscan/web_services/services/evenements/scanneur_service.dart';

class AuthentificationViewmodel extends ChangeNotifier {
  final AuthServiceImpl authService;
  final ScanneurService scanneurService;

  AuthentificationViewmodel({
    required this.authService,
    required this.scanneurService,
  });

  // Controllers pour s'inscrire
  TextEditingController nomController = TextEditingController();
  TextEditingController prenomController = TextEditingController();
  TextEditingController telephoneController = TextEditingController();


  // Controllers pour login
  TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Controllers pour mot de passe (1ere connexion)
  final TextEditingController pwdRecuController = TextEditingController();
  final TextEditingController nouveauPwdController = TextEditingController();
  final TextEditingController confirmerPwdController = TextEditingController();

  // Controllers pour renitialisation mot de passe
  final TextEditingController adresseEmailController = TextEditingController();
  final emailRegex = RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
  bool isLoading = false;
  String? errorMessage;
  bool isAuthenticated = false;
  ScanneurConnected? scanneurConnected;

  Future<AuthData?> seConnecter() async {
    final login = loginController.text.trim();
    final pwd = passwordController.text.trim();

    if (login.isEmpty || pwd.isEmpty) {
      errorMessage = "Veuillez remplir tous les champs.";
      notifyListeners();
      return null;
    }

    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final AuthData? authData = await authService.login(login, pwd);

      // Stocker le token et le refUsager (clé uniforme)
      await const FlutterSecureStorage().write(
        key: 'auth_token',
        value: authData?.accessToken,
      );
      await const FlutterSecureStorage().write(
        key: 'auth_refScanneur',
        value: authData?.refScanneur,
      );
      passwordController.clear();

      // Récupérer les infos du marchand après login
      await getScanneurConnected();
      customLogger.i(
        "Connexion réussie pour le scanneur: ${scanneurConnected?.prenom ?? ''} ${scanneurConnected?.nom ?? ''}",      );

      return authData;
    } catch (e) {
      customLogger.e("Erreur lors de la connexion : ${e.toString()}");
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<ScanneurRequest?> seInscrire() async {
    try {
      final scanneurRequest = ScanneurRequest(
        prenom: prenomController.text.trim(),
        nom: nomController.text.trim(),
        email: adresseEmailController.text.trim(),
        telephone: telephoneController.text.trim(),
        dateNaissance: adresseEmailController.text.trim(),
      );
      final response = await scanneurService.saveScanneur(scanneurRequest);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getScanneurConnected() async {
    try {
      final String? refScanneur = await const FlutterSecureStorage().read(
        key: 'auth_refScanneur',
      );
      if (refScanneur == null) return;
      scanneurConnected = await authService.getScannerConnected(refScanneur);
      notifyListeners();
    } catch (e) {
      customLogger.e("Erreur lors de la récupération du marchand: $e");
    }
  }

  Future<void> updatePassword() async {
    try {
      UpdatePasswordRequest updatePasswordRequest = UpdatePasswordRequest(
        login: loginController.text.trim(),
        oldPassword: passwordController.text.trim(),
        newPassword: nouveauPwdController.text.trim(),
        confirmNewPassword: confirmerPwdController.text.trim(),
      );
      await authService.updatePassword(updatePasswordRequest);
      loginController.clear();
      passwordController.clear();
      nouveauPwdController.clear();
      confirmerPwdController.clear();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> resetPassword() async {
    try {
      UpdateUserPasswordForgetRequest updateUserPasswordForgetRequest =
      UpdateUserPasswordForgetRequest(
        login: adresseEmailController.text.trim(),
        newPassword: nouveauPwdController.text.trim(),
        confirmNewPassword: confirmerPwdController.text.trim(),
      );
      await authService.resetPassword(updateUserPasswordForgetRequest);
      loginController.clear();
      adresseEmailController.clear();
      passwordController.clear();
      nouveauPwdController.clear();
      confirmerPwdController.clear();
    } catch (e) {
      rethrow;
    }
  }

  void resetForm() {
    loginController.clear();
    passwordController.clear();
    nouveauPwdController.clear();
    confirmerPwdController.clear();
    adresseEmailController.clear();
    errorMessage = null;
    notifyListeners();
  }

  void logout() async {
    await const FlutterSecureStorage().deleteAll();
    isAuthenticated = false;
    notifyListeners();
  }

  void resetToken() async {
    await const FlutterSecureStorage().delete(key: 'auth_token');
    await const FlutterSecureStorage().delete(key: 'auth_refUsager');
    scanneurConnected = null;
    notifyListeners();
  }
}
