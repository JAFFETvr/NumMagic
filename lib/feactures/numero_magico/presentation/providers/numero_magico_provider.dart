import 'package:flutter/material.dart';
import 'package:numero_magico/feactures/numero_magico/domain/entitie/juego_entity.dart';
import 'package:numero_magico/feactures/numero_magico/domain/usesCases/adivinar_use_case.dart';
import 'package:numero_magico/feactures/numero_magico/domain/usesCases/reiniciar_use_case.dart';

class NumeroMagicoProvider extends ChangeNotifier {
  final AdivinarUseCase _adivinarUseCase;
  final ReiniciarUseCase _reiniciarUseCase;

  JuegoEntity? _juego;
  String? _errorMessage;

  JuegoEntity? get juego => _juego;
  String? get errorMessage => _errorMessage;

  NumeroMagicoProvider({
    required AdivinarUseCase adivinarUseCase,
    required ReiniciarUseCase reiniciarUseCase,
  })  : _adivinarUseCase = adivinarUseCase,
        _reiniciarUseCase = reiniciarUseCase {
    iniciarJuego();
  }

  void iniciarJuego() {
    _juego = _reiniciarUseCase.execute();
    _errorMessage = null;
    notifyListeners();
  }

  void adivinar(String texto) {
    final numero = int.tryParse(texto);

    if (numero == null) {
      _errorMessage = 'Escribe un número válido';
      notifyListeners();
      return;
    }

    if (numero < 1 || numero > 100) {
      _errorMessage = 'El número debe ser entre 1 y 100';
      notifyListeners();
      return;
    }

    if (_juego == null || _juego!.juegoTerminado) {
      return;
    }

    _errorMessage = null;
    _juego = _adivinarUseCase.execute(
      juegoActual: _juego!,
      numeroIngresado: numero,
    );
    notifyListeners();
  }
}
