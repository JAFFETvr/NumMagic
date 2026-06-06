import 'dart:math';
import 'package:numero_magico/feactures/numero_magico/domain/entitie/juego_entity.dart';
import 'package:numero_magico/feactures/numero_magico/domain/repositories/numero_magico_repository.dart';

class NumeroMagicoRepositoryImpl implements NumeroMagicoRepository {
  final Random _random = Random();

  @override
  JuegoEntity crearJuego() {
    final numero = _random.nextInt(100) + 1;

    return JuegoEntity(
      numeroSecreto: numero,
      intentosMaximos: 7,
      intentosUsados: 0,
      mensaje: '¡Adivina el número del 1 al 100!',
      juegoTerminado: false,
      gano: false,
    );
  }

  @override
  JuegoEntity adivinar({
    required JuegoEntity juegoActual,
    required int numeroIngresado,
  }) {
    if (juegoActual.juegoTerminado) {
      return juegoActual;
    }

    final nuevosIntentos = juegoActual.intentosUsados + 1;

    final diferencia = (numeroIngresado - juegoActual.numeroSecreto).abs();

    if (numeroIngresado == juegoActual.numeroSecreto) {
      return JuegoEntity(
        numeroSecreto: juegoActual.numeroSecreto,
        intentosMaximos: juegoActual.intentosMaximos,
        intentosUsados: nuevosIntentos,
        mensaje: '🎉 ¡Adivinaste! El número era ${juegoActual.numeroSecreto}',
        juegoTerminado: true,
        gano: true,
      );
    }

    if (nuevosIntentos >= juegoActual.intentosMaximos) {
      return JuegoEntity(
        numeroSecreto: juegoActual.numeroSecreto,
        intentosMaximos: juegoActual.intentosMaximos,
        intentosUsados: nuevosIntentos,
        mensaje: '😢 ¡Perdiste! El número era ${juegoActual.numeroSecreto}',
        juegoTerminado: true,
        gano: false,
      );
    }

    String pista;

    if (diferencia <= 5) {
      pista = '🔥 ¡Estás MUY CERCA! ';
    } else if (diferencia <= 15) {
      pista = '🌡️ ¡Estás cerca! ';
    } else if (diferencia <= 30) {
      pista = '😐 Tibio... ';
    } else {
      pista = '🥶 ¡Estás MUY LEJOS! ';
    }

    if (numeroIngresado < juegoActual.numeroSecreto) {
      pista += 'El número es MAYOR ⬆️';
    } else {
      pista += 'El número es MENOR ⬇️';
    }

    return JuegoEntity(
      numeroSecreto: juegoActual.numeroSecreto,
      intentosMaximos: juegoActual.intentosMaximos,
      intentosUsados: nuevosIntentos,
      mensaje: pista,
      juegoTerminado: false,
      gano: false,
    );
  }
}
