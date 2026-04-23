import 'package:flutter/material.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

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
        title: const Text('Términos de Servicio'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: SelectionArea(
            child: DefaultTextStyle(
              style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: cs.onSurface) ??
                  const TextStyle(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TÉRMINOS DE SERVICIO',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: cs.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'HOLO',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: cs.secondary,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Última actualización: $dateLabel',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: cs.secondary,
                        ),
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '1. Aceptación de los términos'),
                  const SizedBox(height: 4),
                  const Text(
                    'Al descargar, instalar o utilizar la aplicación HOLO (en adelante, "la Aplicación"), '
                    'el usuario acepta cumplir con los presentes Términos de Servicio.',
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Si el usuario no está de acuerdo con estos términos, deberá abstenerse de utilizar la Aplicación.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '2. Descripción del servicio'),
                  const SizedBox(height: 4),
                  const Text(
                    'HOLO es una aplicación diseñada para:',
                  ),
                  const SizedBox(height: 4),
                  const Text('• Captura y gestión de datos geoespaciales.'),
                  const Text('• Registro de coordenadas GPS y puntos.'),
                  const Text('• Asociación de atributos y fotografías.'),
                  const Text('• Exportación de información en formatos como KML, KMZ, ZIP u otros.'),
                  const SizedBox(height: 4),
                  const Text(
                    'La Aplicación funciona como herramienta técnica de registro y procesamiento de '
                    'información generada por el usuario.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '3. Uso permitido'),
                  const SizedBox(height: 4),
                  const Text('El usuario se compromete a:'),
                  const SizedBox(height: 4),
                  const Text('• Utilizar la Aplicación conforme a la ley aplicable.'),
                  const Text('• No emplearla para actividades ilícitas.'),
                  const Text('• No intentar vulnerar la seguridad del sistema.'),
                  const Text(
                    '• No realizar ingeniería inversa, descompilación o modificación no autorizada del software.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '4. Responsabilidad sobre la información'),
                  const SizedBox(height: 4),
                  const Text('El usuario es el único responsable de:'),
                  const SizedBox(height: 4),
                  const Text('• La veracidad de los datos ingresados.'),
                  const Text('• El uso que dé a la información exportada.'),
                  const Text(
                    '• El cumplimiento de normativas locales relacionadas con captura de datos geográficos o fotografías.',
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'HOLO no valida ni certifica la exactitud técnica de los datos capturados '
                    '(por ejemplo, precisión GPS, altitud o coordenadas).',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '5. Propiedad intelectual'),
                  const SizedBox(height: 4),
                  const Text('Todos los derechos sobre:'),
                  const SizedBox(height: 4),
                  const Text('• Código fuente'),
                  const Text('• Diseño'),
                  const Text('• Interfaz gráfica'),
                  const Text('• Marca HOLO'),
                  const SizedBox(height: 4),
                  const Text('pertenecen a su titular.'),
                  const SizedBox(height: 4),
                  const Text(
                    'El uso de la Aplicación no otorga derechos de propiedad sobre la misma.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '6. Datos del usuario'),
                  const SizedBox(height: 4),
                  const Text('Los datos generados dentro de la Aplicación:'),
                  const SizedBox(height: 4),
                  const Text('• Son propiedad del usuario.'),
                  const Text('• Se tratan de forma individual y privada.'),
                  const Text(
                    '• El tratamiento de datos se regula adicionalmente en la Política de Privacidad.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '7. Disponibilidad del servicio'),
                  const SizedBox(height: 4),
                  const Text('HOLO puede:'),
                  const SizedBox(height: 4),
                  const Text('• Actualizar, modificar o mejorar la Aplicación.'),
                  const Text('• Suspender temporalmente el servicio por mantenimiento.'),
                  const Text('• Descontinuar funcionalidades si es necesario.'),
                  const SizedBox(height: 4),
                  const Text('No se garantiza disponibilidad ininterrumpida.'),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '8. Limitación de responsabilidad'),
                  const SizedBox(height: 4),
                  const Text('HOLO no será responsable por:'),
                  const SizedBox(height: 4),
                  const Text('• Pérdida de datos causada por el usuario.'),
                  const Text('• Errores derivados de fallos del dispositivo.'),
                  const Text('• Inexactitud en datos GPS.'),
                  const Text('• Daños indirectos derivados del uso de la Aplicación.'),
                  const SizedBox(height: 4),
                  const Text('El usuario asume el uso bajo su propio riesgo.'),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '9. Actualizaciones'),
                  const SizedBox(height: 4),
                  const Text(
                    'La Aplicación puede recibir actualizaciones automáticas que modifiquen o mejoren funcionalidades.',
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'El uso continuado después de una actualización implica aceptación de los términos vigentes.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '10. Terminación'),
                  const SizedBox(height: 4),
                  const Text(
                    'El usuario puede dejar de usar la Aplicación en cualquier momento desinstalándola.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '11. Legislación aplicable'),
                  const SizedBox(height: 4),
                  const Text(
                    'Estos Términos se rigen por las leyes de Perú.',
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Cualquier controversia será resuelta ante las autoridades competentes de dicha jurisdicción.',
                  ),
                  const SizedBox(height: 16),
                  _sectionTitle(context, '12. Contacto'),
                  const SizedBox(height: 4),
                  const Text('Empresa: HOLO'),
                  const Text('Correo: overrider01110110@gmail.com'),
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
