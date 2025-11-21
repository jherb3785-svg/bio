import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class RegistroNutritivoScreen extends StatefulWidget {
  const RegistroNutritivoScreen({super.key});

  @override
  State<RegistroNutritivoScreen> createState() => _RegistroNutritivoScreenState();
}

class _RegistroNutritivoScreenState extends State<RegistroNutritivoScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _direccionController = TextEditingController();
  final TextEditingController _telefonoCorreoController = TextEditingController();
  final TextEditingController _pesoActualController = TextEditingController();
  final TextEditingController _pesoNormalController = TextEditingController();

  String? _genero;
  String? _nivelActividad;
  final String _tipoInforme = 'Wellness';
  DateTime _fechaInforme = DateTime.now();

  late String _idInforme;

  @override
  void initState() {
    super.initState();
    _idInforme = _generarIdInforme();
  }

  String _generarIdInforme() {
    final random = Random();
    int numero = 100000 + random.nextInt(900000);
    return 'WELL$numero';
  }

  Future<void> _seleccionarFecha(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _fechaInforme,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _fechaInforme) {
      setState(() {
        _fechaInforme = picked;
      });
    }
  }

  void _guardarFormulario() {
    if (_formKey.currentState!.validate() && _genero != null && _nivelActividad != null) {
      final registro = {
        'ID Informe': _idInforme,
        'Nombre completo': _nombreController.text.trim(),
        'Edad': _edadController.text.trim(),
        'Dirección': _direccionController.text.trim(),
        'Género': _genero!,
        'Teléfono/Correo': _telefonoCorreoController.text.trim(),
        'Peso actual': _pesoActualController.text.trim(),
        'Peso normal': _pesoNormalController.text.trim(),
        'Nivel actividad física': _nivelActividad!,
        'Tipo de informe': _tipoInforme,
        'Fecha del informe': DateFormat('yyyy-MM-dd').format(_fechaInforme),
      };

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Registro guardado'),
          content: Text(registro.entries.map((e) => '${e.key}: ${e.value}').join('\n')),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _formKey.currentState!.reset();
                setState(() {
                  _genero = null;
                  _nivelActividad = null;
                  _fechaInforme = DateTime.now();
                  _idInforme = _generarIdInforme();
                });
              },
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );
    } else {
      if (_genero == null || _nivelActividad == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Selecciona género y nivel de actividad física')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro Nutritivo del Cliente'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('ID del informe: $_idInforme', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),

              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre completo',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Ingresa el nombre completo' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _edadController,
                decoration: const InputDecoration(
                  labelText: 'Edad',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa la edad';
                  final n = int.tryParse(v);
                  if (n == null || n <= 0) return 'Edad inválida';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _direccionController,
                decoration: const InputDecoration(
                  labelText: 'Dirección',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Ingresa la dirección' : null,
              ),
              const SizedBox(height: 16),

              const Text('Género', style: TextStyle(fontWeight: FontWeight.w600)),
              DropdownButtonFormField<String>(
                initialValue: _genero,
                items: const [
                  DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
                  DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                  DropdownMenuItem(value: 'No binario', child: Text('No binario')),
                ],
                onChanged: (String? value) {
                  setState(() {
                    _genero = value;
                  });
                },
                validator: (v) => v == null ? 'Selecciona género' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _telefonoCorreoController,
                decoration: const InputDecoration(
                  labelText: 'Teléfono / Correo electrónico',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Ingresa teléfono o correo' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _pesoActualController,
                decoration: const InputDecoration(
                  labelText: 'Peso actual (kg)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa peso actual';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Peso inválido';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _pesoNormalController,
                decoration: const InputDecoration(
                  labelText: 'Peso normal (kg)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa peso normal';
                  final n = double.tryParse(v);
                  if (n == null || n <= 0) return 'Peso inválido';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              const Text('Nivel de actividad física', style: TextStyle(fontWeight: FontWeight.w600)),
              DropdownButtonFormField<String>(
                initialValue: _nivelActividad,
                items: const [
                  DropdownMenuItem(value: 'Sedentario', child: Text('Sedentario')),
                  DropdownMenuItem(value: 'Moderado', child: Text('Moderado')),
                  DropdownMenuItem(value: 'Activo', child: Text('Activo')),
                ],
                onChanged: (String? value) {
                  setState(() {
                    _nivelActividad = value;
                  });
                },
                validator: (v) => v == null ? 'Selecciona nivel de actividad física' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                initialValue: _tipoInforme,
                decoration: const InputDecoration(
                  labelText: 'Tipo de informe',
                  border: OutlineInputBorder(),
                ),
                enabled: false,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Text('Fecha del informe: ${DateFormat('yyyy-MM-dd').format(_fechaInforme)}'),
                  ),
                  ElevatedButton(
                    onPressed: () => _seleccionarFecha(context),
                    child: const Text('Seleccionar fecha'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _guardarFormulario,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Guardar', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

