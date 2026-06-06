import 'package:numero_magico/feactures/numero_magico/domain/entitie/juego_entity.dart';
import 'package:numero_magico/feactures/numero_magico/domain/repositories/numero_magico_repository.dart';

class ReiniciarUseCase {
  final NumeroMagicoRepository _repository;

  ReiniciarUseCase(this._repository);

  JuegoEntity execute() {
    return _repository.crearJuego();
  }
}
