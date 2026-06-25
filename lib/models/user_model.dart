class UserModel {
  final String nombre;
  final String apellido;
  final String email;
  final String dni;

  UserModel({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.dni,
  });

  String get nombreCompleto => '$nombre $apellido';
}