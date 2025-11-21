import 'package:flutter/material.dart';
import 'registro_nutritivo_screen.dart';
import 'main.dart'; // Para LoginScreen
import 'resumen_epigenetico_screen.dart';
import 'consulta_informes_screen.dart';
import 'informe_paciente_screen.dart'; // Nueva pantalla para consultar informe por ID

class MainMenuScreen extends StatelessWidget {
  final String userType; // "doctor" o "paciente"

  const MainMenuScreen({super.key, required this.userType});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> doctorOptions = [
      {'title': 'Registrar cliente', 'icon': Icons.person_add},
      {'title': 'Resumen general del estado epigenético', 'icon': Icons.insights},
      {'title': 'Consultar informes', 'icon': Icons.search},
      {'title': 'Cerrar sesión', 'icon': Icons.logout},
    ];

    final List<Map<String, dynamic>> pacienteOptions = [
      {'title': 'Consultar informe por ID', 'icon': Icons.search},
      {'title': 'Cerrar sesión', 'icon': Icons.logout},
    ];

    final options = userType == 'doctor' ? doctorOptions : pacienteOptions;

    return Scaffold(
      appBar: AppBar(
        title: Text('Menú Principal - ${userType[0].toUpperCase()}${userType.substring(1)}'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Icon(option['icon'], color: Colors.teal),
              title: Text(option['title']),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                if (option['title'] == 'Cerrar sesión') {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (route) => false,
                  );
                } else if (option['title'] == 'Registrar cliente') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegistroNutritivoScreen()),
                  );
                } else if (option['title'] == 'Resumen general del estado epigenético') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ResumenEpigeneticoScreen()),
                  );
                } else if (option['title'] == 'Consultar informes') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ConsultaInformesScreen()),
                  );
                } else if (option['title'] == 'Consultar informe por ID') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const InformePacienteScreen()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Opción: ${option['title']}')),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
