import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:numero_magico/feactures/numero_magico/presentation/providers/numero_magico_provider.dart';
import 'package:numero_magico/feactures/numero_magico/presentation/components/intentos_indicator.dart';
import 'package:numero_magico/feactures/numero_magico/presentation/components/adivinar_form.dart';

class NumeroMagicoScreen extends StatelessWidget {
  const NumeroMagicoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NumeroMagicoProvider>();
    final juego = provider.juego;

    if (juego == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎯 Número Mágico'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              '¿Puedes adivinar el número?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Número entre 1 y 100 • ${juego.intentosMaximos} intentos',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            IntentosIndicator(
              intentosUsados: juego.intentosUsados,
              intentosMaximos: juego.intentosMaximos,
            ),

            const SizedBox(height: 8),

            Text(
              'Intentos: ${juego.intentosUsados} / ${juego.intentosMaximos}',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 32),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _colorDelMensaje(juego.juegoTerminado, juego.gano),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                juego.mensaje,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 16),

            if (provider.errorMessage != null)
              Text(
                provider.errorMessage!,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 14,
                ),
              ),

            const SizedBox(height: 24),

            AdivinarForm(
              deshabilitado: juego.juegoTerminado,
              onAdivinar: (texto) {
                context.read<NumeroMagicoProvider>().adivinar(texto);
              },
            ),

            const Spacer(),

            if (juego.juegoTerminado)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<NumeroMagicoProvider>().iniciarJuego();
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'Jugar de nuevo',
                    style: TextStyle(fontSize: 18),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _colorDelMensaje(bool terminado, bool gano) {
    if (!terminado) {
      return Colors.deepPurple.shade50;
    }
    if (gano) {
      return Colors.green.shade100;
    }
    return Colors.red.shade100;
  }
}
