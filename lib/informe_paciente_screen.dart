import 'package:flutter/material.dart';

class InformePacienteScreen extends StatefulWidget {
  const InformePacienteScreen({super.key});

  @override
  State<InformePacienteScreen> createState() => _InformePacienteScreenState();
}

class _InformePacienteScreenState extends State<InformePacienteScreen> {
  final TextEditingController _idController = TextEditingController();
  Map<String, dynamic>? informeEncontrado;
  String? error;
  bool isLoading = false;

  // Método para buscar informe por ID — por ahora solo simula la búsqueda
  Future<Map<String, dynamic>?> obtenerInformePorId(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    // Aquí implementa la consulta real a tu base de datos o API
    return null; // Retorna null para indicar no encontrado
  }

  Future<void> buscarInforme() async {
    final id = _idController.text.trim();
    if (id.isEmpty) {
      setState(() {
        error = 'Por favor ingrese un ID válido.';
        informeEncontrado = null;
      });
      return;
    }

    setState(() {
      isLoading = true;
      error = null;
      informeEncontrado = null;
    });

    try {
      final resultado = await obtenerInformePorId(id);
      setState(() {
        informeEncontrado = resultado;
        error = resultado == null ? 'No se encontró ningún informe con ID $id' : null;
      });
    } catch (e) {
      setState(() {
        error = 'Error al buscar informe: $e';
        informeEncontrado = null;
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta Informe Epigenético'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _idController,
              decoration: const InputDecoration(
                labelText: 'Ingrese ID del informe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              enabled: !isLoading,
              onSubmitted: (_) => buscarInforme(),
            ),
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: isLoading ? null : buscarInforme,
              icon: const Icon(Icons.search),
              label: const Text('Buscar'),
            ),
            const SizedBox(height: 30),
            if (isLoading) const CircularProgressIndicator(),
            if (error != null && !isLoading)
              Text(
                error!,
                style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            if (informeEncontrado != null && !isLoading) ...[
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tipo de Informe: ${informeEncontrado!['tipo'] ?? '-'}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Paciente: ${informeEncontrado!['nombrePaciente'] ?? '-'}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Fecha: ${informeEncontrado!['fecha'] ?? '-'}',
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Resumen:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        informeEncontrado!['resumen'] ?? '-',
                        style: const TextStyle(fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
