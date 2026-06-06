import 'package:numero_magico/feactures/numero_magico/domain/entitie/juego_entity.dart';

abstract class NumeroMagicoRepository {
  JuegoEntity crearJuego();

  JuegoEntity adivinar({
    required JuegoEntity juegoActual,
    required int numeroIngresado,
  });
}
