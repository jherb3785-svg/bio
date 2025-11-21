import 'package:flutter/material.dart';

class ConsultaInformesScreen extends StatefulWidget {
  const ConsultaInformesScreen({super.key});

  @override
  State<ConsultaInformesScreen> createState() => _ConsultaInformesScreenState();
}

class _ConsultaInformesScreenState extends State<ConsultaInformesScreen> {
  final TextEditingController _controller = TextEditingController();

  String criterioSeleccionado = 'Nombre Completo';

  final List<String> criterios = ['Nombre Completo', 'ID de Informe'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de Informes'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selecciona el criterio de búsqueda:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            DropdownButton<String>(
              value: criterioSeleccionado,
              onChanged: (String? nuevoValor) {
                if (nuevoValor != null) {
                  setState(() {
                    criterioSeleccionado = nuevoValor;
                    _controller.clear();
                  });
                }
              },
              items: criterios
                  .map((c) => DropdownMenuItem<String>(
                        value: c,
                        child: Text(c),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Ingrese $criterioSeleccionado',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Buscar Informe'),
                onPressed: () {
                  final textoBusqueda = _controller.text.trim();
                  if (textoBusqueda.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Por favor ingrese un valor para buscar.'),
                      ),
                    );
                    return;
                  }

                  // Aquí va la lógica para buscar en tu base de datos o API
                  // Por ahora solo mostramos un diálogo con los datos ingresados
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Búsqueda'),
                      content: Text(
                          'Buscando informe por $criterioSeleccionado:\n"$textoBusqueda"'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
