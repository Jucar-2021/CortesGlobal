import 'package:material_ui/material_ui.dart';
import '../../api/user/adminUser_api.dart';
import '../../api/consumoPHP.dart';

class EditUser extends StatefulWidget {
  final int idUsuario;
  final String usuario;
  final String nombre;
  final String apellidoPaterno;
  final String apellidoMaterno;
  final String numeroCel;

  const EditUser({
    super.key,
    required this.idUsuario,
    required this.usuario,
    required this.nombre,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.numeroCel,
  });

  @override
  State<EditUser> createState() => _EditUserState();
}

class _EditUserState extends State<EditUser> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit User')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text('ID Usuario: ${widget.idUsuario}'),
          Text('Usuario: ${widget.usuario}'),
          Text('Nombre: ${widget.nombre}'),
          Text('Apellido Paterno: ${widget.apellidoPaterno}'),
          Text('Apellido Materno: ${widget.apellidoMaterno}'),
          Text('Número Cel: ${widget.numeroCel}'),
        ],
      ),
    );
  }
}
