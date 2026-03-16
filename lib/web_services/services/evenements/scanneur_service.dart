import '../../../models/Request/scanneur_request.dart';

abstract class ScanneurService {
  Future<ScanneurRequest> saveScanneur(ScanneurRequest usagerRequest);

}