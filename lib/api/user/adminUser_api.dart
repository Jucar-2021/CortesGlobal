import '../consumoPHP.dart';

class UserAdminApi {
  final ApiService api;
  UserAdminApi(this.api);

  Future<List<Map<String, dynamic>>> getUser() async {
    final res = await api.postJson('User/listar.php', {});
    final data = res['data'];

    if (data is List) {
      return data.map((e) => Map<String, dynamic>.from(e)).toList();
    } else {
      throw Exception('Respuesta inesperada: "data" no es una lista');
    }
  }

  Future<void> updatePassword(int idUsuario, String pass) async {
    await api.postJson('User/updatePass.php', {
      'idUsuario': idUsuario,
      'pass': pass,
    });
  }

  Future<Map<String, dynamic>> getDataUser(int isUsuario) async {
    final res = await api.postJson('User/getDataUser.php', {
      'isUsuario': isUsuario,
    });
    final data = res['data'];

    if (data is Map<String, dynamic>) {
      return Map<String, dynamic>.from(data);
    } else {
      throw Exception('Respuesta inesperada: ');
    }
  }

  Future<void> updateUser(
    int idUsuario,
    String nombre,
    String apellidoPaterno,
    String apellidoMaterno,
    String telefono,
  ) async {
    await api.postJson('User/updateUser.php', {
      'idUsuario': idUsuario,
      'nombre': nombre,
      'apellidoPaterno': apellidoPaterno,
      'apellidoMaterno': apellidoMaterno,
      'telefono': telefono,
    });
  }
}
