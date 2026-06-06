import 'package:numero_magico/feactures/numero_magico/domain/entitie/juego_entity.dart';
import 'package:numero_magico/feactures/numero_magico/domain/repositories/numero_magico_repository.dart';

class AdivinarUseCase {
  final NumeroMagicoRepository _repository;

  AdivinarUseCase(this._repository);

  JuegoEntity execute({
    required JuegoEntity juegoActual,
    required int numeroIngresado,
  }) {
    return _repository.adivinar(
      juegoActual: juegoActual,
      numeroIngresado: numeroIngresado,
    );
  }
}
