// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class ResumenEpigeneticoScreen extends StatefulWidget {
  const ResumenEpigeneticoScreen({super.key});

  @override
  State<ResumenEpigeneticoScreen> createState() =>
      _ResumenEpigeneticoScreenState();
}

class _ResumenEpigeneticoScreenState extends State<ResumenEpigeneticoScreen> {
  final vitaminas = <String>['Vitamina A', 'Vitamina C', 'Vitamina D', 'Vitamina E', 'Vitamina K'];
  late List<bool> seleccionVitaminas;

  final aminoacidos = <String>[
    'Histidina',
    'Isoleucina',
    'Leucina',
    'Lisina',
    'Metionina',
    'Fenilalanina',
    'Treonina',
    'Triptófano',
    'Valina'
  ];
  late List<bool> seleccionAminoacidos;

  final resultados = <String>['Alta', 'Media', 'Baja'];
  late List<bool> seleccionResultado;

  final recomendaciones = <String>[
    'Aumentar alimentos ricos en vitaminas y antioxidantes (espinacas, brócoli, kiwi, papaya, limón, etc.)',
    'Favorecer proteínas de alta calidad (pescado, huevo, pollo, lentejas)',
    'Beber suficiente agua y dormir de 7–9 horas diarias',
    'Evitar exposición excesiva a ondas electromagnéticas y toxinas ambientales',
  ];
  late List<bool> seleccionRecomendaciones;

  final alimentosEvitar = <String>[
    'Camote',
    'Uvas verdes',
    'Huevos',
    'Fresa',
    'Naranja',
    'Limón',
    'Moras',
    'Pimiento verde',
    'Pistacho',
    'Avellanas',
  ];
  late List<bool> seleccionAlimentos;

  final aditivosEvitar = <String>[
    'E-632 (Inosinato dipotásico)',
    'E-470a (Sales de sodio/potasio/calcio de ácidos grasos)',
    'E-407 (Carragenanos)',
    'E-334 (Ácido tartárico)',
    'E-297 (Ácido fumárico)',
    'E-242 (Dimetil dicarbonato)',
    'E-172 (Óxidos e hidróxidos de hierro)',
    'E-110 (Amarillo ocaso FCF)',
    'Jarabe de maíz alto en fructosa',
    'Aspartamo',
    'Glutamato monosódico',
    'Colorantes artificiales',
  ];
  late List<bool> seleccionAditivos;

  @override
  void initState() {
    super.initState();
    seleccionVitaminas = List<bool>.filled(vitaminas.length, false);
    seleccionAminoacidos = List<bool>.filled(aminoacidos.length, false);
    seleccionResultado = List<bool>.filled(resultados.length, false);
    seleccionRecomendaciones = List<bool>.filled(recomendaciones.length, false);
    seleccionAlimentos = List<bool>.filled(alimentosEvitar.length, false);
    seleccionAditivos = List<bool>.filled(aditivosEvitar.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resumen General del Estado Epigenético'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🧬 Marcadores epigenéticos evaluados:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),

            const Text(
              'Vitaminas:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            ...List.generate(
              vitaminas.length,
              (index) => CheckboxListTile(
                title: Text(vitaminas[index]),
                value: seleccionVitaminas[index],
                onChanged: (bool? value) {
                  setState(() {
                    seleccionVitaminas[index] = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
              ),
            ),

            const SizedBox(height: 12),
            const Text(
              'Aminoácidos:',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            ...List.generate(
              aminoacidos.length,
              (index) => CheckboxListTile(
                title: Text(aminoacidos[index]),
                value: seleccionAminoacidos[index],
                onChanged: (bool? value) {
                  setState(() {
                    seleccionAminoacidos[index] = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              '💡 Resultado general:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
                'Indica si el paciente presenta una necesidad Alta, Media o Baja de optimización epigenética.'),
            const SizedBox(height: 8),

            ...List.generate(
              resultados.length,
              (index) => CheckboxListTile(
                title: Text(resultados[index]),
                value: seleccionResultado[index],
                onChanged: (bool? value) {
                  setState(() {
                    for (var i = 0; i < seleccionResultado.length; i++) {
                      seleccionResultado[i] = false;
                    }
                    seleccionResultado[index] = value ?? false;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
              ),
            ),

            const SizedBox(height: 24),
            Text(
              '🍎 Recomendaciones generales:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: recomendaciones.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(recomendaciones[index]),
                  value: seleccionRecomendaciones[index],
                  onChanged: (bool? value) {
                    setState(() {
                      seleccionRecomendaciones[index] = value ?? false;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 24),
            Text(
              '⚠ Alimentos a evitar durante 90 días:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text(
                'Evítalos solo temporalmente para reducir la carga enzimática y mejorar la digestión.'),
            const SizedBox(height: 8),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: alimentosEvitar.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(alimentosEvitar[index]),
                  value: seleccionAlimentos[index],
                  onChanged: (bool? value) {
                    setState(() {
                      seleccionAlimentos[index] = value ?? false;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 16),
            const Text(
              '⚠️ Aditivos a evitar (90 días):',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: aditivosEvitar.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(aditivosEvitar[index]),
                  value: seleccionAditivos[index],
                  onChanged: (bool? value) {
                    setState(() {
                      seleccionAditivos[index] = value ?? false;
                    });
                  },
                );
              },
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final seleccionadasVitaminas = <String>[];
                for (var i = 0; i < vitaminas.length; i++) {
                  if (seleccionVitaminas[i]) {
                    seleccionadasVitaminas.add(vitaminas[i]);
                  }
                }

                final seleccionadasAminoacidos = <String>[];
                for (var i = 0; i < aminoacidos.length; i++) {
                  if (seleccionAminoacidos[i]) {
                    seleccionadasAminoacidos.add(aminoacidos[i]);
                  }
                }

                String resultadoGeneral = 'Ninguno';
                for (var i = 0; i < resultados.length; i++) {
                  if (seleccionResultado[i]) {
                    resultadoGeneral = resultados[i];
                    break;
                  }
                }

                final seleccionadasRec = <String>[];
                for (var i = 0; i < recomendaciones.length; i++) {
                  if (seleccionRecomendaciones[i]) {
                    seleccionadasRec.add(recomendaciones[i]);
                  }
                }
                final seleccionadasAli = <String>[];
                for (var i = 0; i < alimentosEvitar.length; i++) {
                  if (seleccionAlimentos[i]) {
                    seleccionadasAli.add(alimentosEvitar[i]);
                  }
                }
                final seleccionadasAdi = <String>[];
                for (var i = 0; i < aditivosEvitar.length; i++) {
                  if (seleccionAditivos[i]) {
                    seleccionadasAdi.add(aditivosEvitar[i]);
                  }
                }

                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Resumen de selección'),
                    content: SingleChildScrollView(
                      child: ListBody(
                        children: [
                          Text('Vitaminas seleccionadas: ${seleccionadasVitaminas.join(', ')}'),
                          const SizedBox(height: 8),
                          Text('Aminoácidos seleccionados: ${seleccionadasAminoacidos.join(', ')}'),
                          const SizedBox(height: 8),
                          Text('Resultado general: $resultadoGeneral'),
                          const SizedBox(height: 12),
                          const Text('Recomendaciones seleccionadas:'),
                          ...seleccionadasRec.map((e) => Text('- $e')),
                          const SizedBox(height: 12),
                          const Text('Alimentos a evitar seleccionados:'),
                          ...seleccionadasAli.map((e) => Text('- $e')),
                          const SizedBox(height: 12),
                          const Text('Aditivos a evitar seleccionados:'),
                          ...seleccionadasAdi.map((e) => Text('- $e')),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar')),
                    ],
                  ),
                );
              },
              child: const Text('Guardar Selección'),
            ),

            const SizedBox(height: 24),
            // Nota final eliminada
          ],
        ),
      ),
    );
  }
}

