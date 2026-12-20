import 'package:material_ui/material_ui.dart';
import '../consumoPHP.dart';
import '../../administrador/authServise/authServise.dart';

class UserApi {
  final ApiService api;
  UserApi(this.api);

  Future<bool> registrarUsuario(
    String usuario,
    String pass,
    String nombre,
    String apellidoPaterno,
    String apellidoMaterno,
    String telefono,
  ) async {
    await api.postJson('User/registrar.php', {
      'usuario': usuario,
      'pass': pass,
      'nombre': nombre,
      'apellidoPaterno': apellidoPaterno,
      'apellidoMaterno': apellidoMaterno,
      'numeroCel': telefono,
    });
    return true;
  }

  Future<Map<String, dynamic>?> validarUsuario(
    String usuario,
    String pass,
    String empresa,
  ) async {
    try {
      final res = await api.postJson('User/validar.php', {
        'usuario': usuario,
        'pass': pass,
        'empresa': empresa,
      });

      if (res['ok'] == true) {
        await AuthService.guardarToken(res['token']);
        return res;
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> validarAdmin(int clave, String empresa) async {
    try {
      debugPrint('=== Validando Admin ===');

      final res = await api.postJson('User/admin/validarAdmin.php', {
        'clave': clave,
        'empresa': empresa,
      });

      if (res['ok'] == true) {
        await AuthService.guardarToken(res['token']);

        return res;
      }

      debugPrint('Validación fallida');
      return null;
    } catch (e) {
      debugPrint('Error en validarAdmin: $e');
      return null;
    }
  }
}
