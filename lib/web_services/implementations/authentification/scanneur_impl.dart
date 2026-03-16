

import 'package:dio/dio.dart';
import 'package:tickupscan/models/Request/scanneur_request.dart';
import 'package:tickupscan/ressources/utils/log_config.dart';
import 'package:tickupscan/web_services/dio_client/api_error_handler.dart';
import 'package:tickupscan/web_services/dio_client/dio_client.dart';

import '../../services/evenements/scanneur_service.dart';

class ScanneurImpl implements ScanneurService {
  final dioClient = DioClient();

  @override
  Future<ScanneurRequest> saveScanneur(ScanneurRequest scanneurRequest) async {
    try {
      print(" request: ${scanneurRequest.toJson()}");

      final response = await dioClient.dio.post(
        "/scanneurs/scanneur",
        data: scanneurRequest.toJson(),
      );

      customLogger.i(" Response scanneur  ::: ${response.data}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ScanneurRequest.fromJson(response.data);
      } else {
        customLogger.i(" Erreur lors de la création du scanneur  ::: ${response.statusCode}");
        throw Exception('Erreur lors de la création du scanneur: ${response.statusCode}');

      }
    } on DioException catch (error) {
      throw ApiErrorHandler.handle(error);
    } catch (e) {
      rethrow;
    }
  }
}