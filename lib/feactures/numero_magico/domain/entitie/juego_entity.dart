class JuegoEntity {
  final int numeroSecreto;
  final int intentosMaximos;
  final int intentosUsados;
  final String mensaje;
  final bool juegoTerminado;
  final bool gano;

  const JuegoEntity({
    required this.numeroSecreto,
    required this.intentosMaximos,
    required this.intentosUsados,
    required this.mensaje,
    required this.juegoTerminado,
    required this.gano,
  });
}
