import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SenaleticasScreen extends StatelessWidget {
  SenaleticasScreen({super.key});

  final Map<String, List<Map<String, String>>> categorias = {
    'Prohibición': [
      {
        'imagen': 'assets/senal_no_parquear.png',
        'descripcion': 'Prohíbe estacionar en el área señalada.',
      },
      {
        'imagen': 'assets/senal_prohibido_girar_izq.png',
        'descripcion': 'Prohíbe girar a la izquierda.',
      },
      {
        'imagen': 'assets/senal_prohibido_girar_der.png',
        'descripcion': 'Prohíbe girar a la derecha.',
      },
      {
        'imagen': 'assets/senal_no_bocina.png',
        'descripcion': 'Prohíbe el uso de la bocina.',
      },
      {
        'imagen': 'assets/senal_prohibido_adelantar.png',
        'descripcion': 'Prohíbe adelantar vehículos.',
      },
    ],
    'Prevención': [
      {
        'imagen': 'assets/senal_curva.png',
        'descripcion': 'Advierte de una curva peligrosa.',
      },
      {
        'imagen': 'assets/senal_peatonal.png',
        'descripcion': 'Indica paso peatonal.',
      },
      {
        'imagen': 'assets/senal_reduccion_calzada.png',
        'descripcion': 'La vía se estrecha.',
      },
      {
        'imagen': 'assets/senal_trabajos_via.png',
        'descripcion': 'Trabajo o mantenimiento en la vía.',
      },
      {
        'imagen': 'assets/senal_escuela.png',
        'descripcion': 'Precaución: niños cruzando.',
      },
      {
        'imagen': 'assets/senal_animales.png',
        'descripcion': 'Paso frecuente de animales.',
      },
      {
        'imagen': 'assets/senal_baches.png',
        'descripcion': 'Superficie irregular o baches.',
      },
      {
        'imagen': 'assets/senal_semaforo.png',
        'descripcion': 'Presencia de semáforo adelante.',
      },
    ],
    'Información': [
      {
        'imagen': 'assets/senal_hospital.png',
        'descripcion': 'Hospital cercano.',
      },
      {
        'imagen': 'assets/senal_parqueadero.png',
        'descripcion': 'Estacionamiento permitido.',
      },
      {
        'imagen': 'assets/senal_gasolinera.png',
        'descripcion': 'Gasolinera disponible.',
      },
      {
        'imagen': 'assets/senal_restaurante.png',
        'descripcion': 'Restaurante cercano.',
      },
      {
        'imagen': 'assets/senal_telefono.png',
        'descripcion': 'Teléfono público cercano.',
      },
    ],
    'Reglamentaria': [
      {
        'imagen': 'assets/senal_ceda.png',
        'descripcion': 'Debe ceder el paso.',
      },
      {
        'imagen': 'assets/senal_stop.png',
        'descripcion': 'Detención obligatoria.',
      },
      {
        'imagen': 'assets/senal_solo_buses.png',
        'descripcion': 'Solo circulación de buses.',
      },
      {
        'imagen': 'assets/senal_sentido_unico.png',
        'descripcion': 'Vía de un solo sentido.',
      },
      {
        'imagen': 'assets/senal_rotonda.png',
        'descripcion': 'Glorieta o rotonda.',
      },
      {
        'imagen': 'assets/senal_zona_escolar.png',
        'descripcion': 'Zona escolar: precaución.',
      },
      {
        'imagen': 'assets/senal_derrumbe.png',
        'descripcion': 'Peligro por deslizamiento de tierra.',
      },
    ],
  };

  // CORREGIDO: sin const y con íconos válidos
  final Map<String, IconData> iconosCategoria = {
    'Prohibición': LucideIcons.circleSlash,
    'Prevención': LucideIcons.alertTriangle,
    'Información': LucideIcons.info,
    'Reglamentaria': LucideIcons.checkCircle2,
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: categorias.keys.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Señaléticas Clasificadas'),
          bottom: TabBar(
            isScrollable: true,
            tabs: categorias.keys.map((categoria) {
              return Tab(
                icon: Icon(iconosCategoria[categoria]),
                text: categoria,
              );
            }).toList(),
          ),
        ),
        body: TabBarView(
          children: categorias.entries.map((entry) {
            final listaSenales = entry.value;
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: listaSenales.length,
              itemBuilder: (context, index) {
                final senal = listaSenales[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        senal['imagen']!,
                        width: 50,
                        height: 50,
                        fit: BoxFit.contain,
                      ),
                    ),
                    title: Text(
                      entry.key,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(senal['descripcion']!),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
