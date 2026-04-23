import 'package:flutter/material.dart';

class ObservationField extends StatelessWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;
  final int maxLength;

  const ObservationField({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.maxLength = 500,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Observaciones',
          style: Theme.of(context)
              .textTheme
              .labelLarge
              ?.copyWith(color: cs.onSurface),
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: initialValue,
          maxLines: 4,
          maxLength: maxLength,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'Escribe aquí los detalles del hallazgo...',
            counterText: '',
            filled: true,
            fillColor: cs.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: cs.outline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: cs.primary),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'Máx. $maxLength caracteres',
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: cs.secondary),
          ),
        ),
      ],
    );
  }
}
