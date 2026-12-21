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
  final ApiService apiService = ApiService();
  late final UserAdminApi userAdminApi;

  final TextEditingController idUsuarioController = TextEditingController();
  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController apellidoPaternoController =
      TextEditingController();
  final TextEditingController apellidoMaternoController =
      TextEditingController();
  final TextEditingController numeroCelController = TextEditingController();

  //Vaniables para adlmacenar los datos del usuario a editar

  late String newNombre;
  late String newApellidoPaterno;
  late String newApellidoMaterno;
  late String newNumeroCel;

  @override
  void initState() {
    super.initState();
    userAdminApi = UserAdminApi(apiService);
    idUsuarioController.text = widget.idUsuario.toString();
    usuarioController.text = widget.usuario;
    nombreController.text = widget.nombre;
    apellidoPaternoController.text = widget.apellidoPaterno;
    apellidoMaternoController.text = widget.apellidoMaterno;
    numeroCelController.text = widget.numeroCel;
  }

  Future<void> upDateUser() async {
    try {} catch (e) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Usuario', style: TextStyle(fontSize: 20)),
      ),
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
