import 'package:flutter/material.dart';

class AdivinarForm extends StatefulWidget {
  final void Function(String texto) onAdivinar;
  final bool deshabilitado;

  const AdivinarForm({
    super.key,
    required this.onAdivinar,
    required this.deshabilitado,
  });

  @override
  State<AdivinarForm> createState() => _AdivinarFormState();
}

class _AdivinarFormState extends State<AdivinarForm> {
  final TextEditingController _controller = TextEditingController();

  void _enviar() {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;

    widget.onAdivinar(texto);

    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            enabled: !widget.deshabilitado,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Escribe un número...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.deepPurple.shade50,
            ),
            onSubmitted: (_) => _enviar(),
          ),
        ),

        const SizedBox(width: 12),

        ElevatedButton(
          onPressed: widget.deshabilitado ? null : _enviar,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Adivinar',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}
