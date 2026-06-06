import 'package:numero_magico/feactures/numero_magico/data/repositories/numero_magico_repository_impl.dart';
import 'package:numero_magico/feactures/numero_magico/domain/usesCases/adivinar_use_case.dart';
import 'package:numero_magico/feactures/numero_magico/domain/usesCases/reiniciar_use_case.dart';

class NumeroMagicoDI {
  static AdivinarUseCase provideAdivinarUseCase() {
    final repository = NumeroMagicoRepositoryImpl();
    return AdivinarUseCase(repository);
  }

  static ReiniciarUseCase provideReiniciarUseCase() {
    final repository = NumeroMagicoRepositoryImpl();
    return ReiniciarUseCase(repository);
  }
}
