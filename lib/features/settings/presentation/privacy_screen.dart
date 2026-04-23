import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    final dateLabel = '${two(now.day)}/${two(now.month)}/${now.year}';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        elevation: 0,
        title: const Text('Política de Privacidad'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SelectionArea(
            child: DefaultTextStyle(
              style:
                  Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: cs.onSurface) ??
                  const TextStyle(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'POLÍTICA DE PRIVACIDAD',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: cs.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'HOLO',
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(color: cs.secondary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Última actualización: $dateLabel',
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: cs.secondary),
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '1. Introducción'),
                  const SizedBox(height: 4),
                  const Text(
                    'En HOLO respetamos y protegemos la privacidad de nuestros usuarios. '
                    'La presente Política de Privacidad describe cómo recopilamos, utilizamos, '
                    'almacenamos y protegemos la información generada a través de nuestra aplicación.',
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'El tratamiento de los datos se realiza de forma individual, privada y particular, '
                    'sin comercialización ni cesión de la información.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '2. Información que recopilamos'),
                  const SizedBox(height: 8),
                  _subsectionTitle(context, '2.1 Información técnica'),
                  const SizedBox(height: 4),
                  const Text('• Coordenadas GPS'),
                  const Text('• Altitud'),
                  const Text(
                    '• Datos técnicos del dispositivo (modelo, sistema operativo, versión de la app)',
                  ),
                  const SizedBox(height: 8),
                  _subsectionTitle(
                    context,
                    '2.2 Información generada por el usuario',
                  ),
                  const SizedBox(height: 4),
                  const Text('• Geometrías (puntos)'),
                  const Text(
                    '• Fotografías capturadas dentro de la aplicación',
                  ),
                  const Text('• Atributos asociados a capas o registros'),
                  const Text('• Archivos exportados (KML, KMZ, ZIP u otros)'),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '3. Finalidad del tratamiento'),
                  const SizedBox(height: 4),
                  const Text('Los datos se utilizan exclusivamente para:'),
                  const SizedBox(height: 4),
                  const Text(
                    '• Permitir el funcionamiento correcto de la aplicación.',
                  ),
                  const Text(
                    '• Generar, visualizar y exportar información geoespacial.',
                  ),
                  const Text('• Mejorar la experiencia de uso.'),
                  const Text('• Garantizar la integridad técnica del sistema.'),
                  const SizedBox(height: 16),
                  _sectionTitle(
                    context,
                    '4. Naturaleza individual del tratamiento',
                  ),
                  const SizedBox(height: 4),
                  const Text('Toda la información generada por el usuario:'),
                  const SizedBox(height: 4),
                  const Text('• Es tratada de manera individual.'),
                  const Text('• No es compartida con otros usuarios.'),
                  const Text('• No es vendida ni transferida a terceros.'),
                  const Text(
                    '• No es utilizada con fines comerciales externos.',
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'La información pertenece exclusivamente al usuario que la genera.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '5. Almacenamiento de la información'),
                  const SizedBox(height: 4),
                  const Text('Los datos pueden almacenarse únicamente:'),
                  const SizedBox(height: 4),
                  const Text('• Localmente en el dispositivo del usuario.'),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '6. Seguridad'),
                  const SizedBox(height: 4),
                  const Text(
                    'Aplicamos medidas técnicas y organizativas razonables para proteger la información contra:',
                  ),
                  const SizedBox(height: 4),
                  const Text('• Alteración'),
                  const Text('• Pérdida'),
                  const Text('• Uso indebido'),
                  const SizedBox(height: 4),
                  const Text(
                    'Sin embargo, ningún sistema es absolutamente infalible.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '7. Permisos del dispositivo'),
                  const SizedBox(height: 4),
                  const Text('La aplicación puede solicitar:'),
                  const SizedBox(height: 4),
                  const Text('• Acceso a ubicación (GPS)'),
                  const Text('• Acceso a cámara'),
                  const Text('• Acceso a almacenamiento'),
                  const SizedBox(height: 4),
                  const Text(
                    'Estos permisos se utilizan únicamente para funcionalidades específicas de la aplicación.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '8. Derechos del usuario'),
                  const SizedBox(height: 4),
                  const Text('El usuario puede:'),
                  const SizedBox(height: 4),
                  const Text('• Acceder a sus datos.'),
                  const Text(
                    '• Revocar permisos del dispositivo en cualquier momento.',
                  ),
                  const Text(
                    '• Desinstalar la aplicación para eliminar datos almacenados localmente.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '9. Cambios en la política'),
                  const SizedBox(height: 4),
                  const Text(
                    'HOLO puede actualizar esta Política de Privacidad cuando sea necesario. '
                    'Los cambios serán publicados dentro de la aplicación o en el sitio oficial.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '10. Contacto'),
                  const SizedBox(height: 4),
                  const Text('Para consultas relacionadas con privacidad:'),
                  const SizedBox(height: 4),
                  const Text('Correo: overrider01110110@gmail.com'),
                  const Text('Empresa: HOLO'),
                  const Text('País: Perú'),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _sectionTitle(BuildContext context, String text) {
  final cs = Theme.of(context).colorScheme;
  return Text(
    text,
    style: Theme.of(context).textTheme.labelLarge?.copyWith(
      color: cs.onSurface,
      fontWeight: FontWeight.w600,
    ),
  );
}

Widget _subsectionTitle(BuildContext context, String text) {
  final cs = Theme.of(context).colorScheme;
  return Text(
    text,
    style: Theme.of(context).textTheme.labelMedium?.copyWith(
      color: cs.secondary,
      fontWeight: FontWeight.w600,
    ),
  );
}
