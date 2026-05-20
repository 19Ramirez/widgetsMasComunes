import 'package:flutter/material.dart';

void main() {
  runApp(const MiAplicacionCompleta());
}

// 1. WIDGET RAÍZ DE LA APLICACIÓN (StatelessWidget)
// Es un widget sin estado porque la configuración de la app no cambia.
class MiAplicacionCompleta extends StatelessWidget {
  const MiAplicacionCompleta({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catálogo de Widgets',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const PantallaWidgets(), // Apunta a nuestra pantalla principal
    );
  }
}

// 2. COMPONENTE PERSONALIZADO (StatelessWidget)
// Muestra cómo pasarle datos a un widget pasivo (mencionado en el primer ejemplo).
class TarjetaUsuario extends StatelessWidget {
  final String nombre;
  const TarjetaUsuario({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.indigo.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.person, color: Colors.indigo, size: 30),
            const SizedBox(width: 15),
            Text(
              'Usuario activo: $nombre',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// 3. PANTALLA PRINCIPAL (StatefulWidget)
// Controla los estados dinámicos del contador, el campo de texto y el switch.
class PantallaWidgets extends StatefulWidget {
  const PantallaWidgets({super.key});

  @override
  State<PantallaWidgets> createState() => _PantallaWidgetsState();
}

class _PantallaWidgetsState extends State<PantallaWidgets> {
  // --- ESTADOS (Variables dinámicas) ---
  int _contador = 0;
  String _textoUsuario = '';
  bool _esModoOscuro = false;

  void _incrementarContador() {
    setState(() {
      _contador++; // Modifica el estado y redibuja la pantalla
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _esModoOscuro ? Colors.grey[900] : Colors.grey[50],
      appBar: AppBar(
        title: const Text('Todos los Widgets en Acción'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              
              const TarjetaUsuario(nombre: 'Desarrollador Flutter'),
              const SizedBox(height: 20), 

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _esModoOscuro ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Cambiar color de fondo:',
                      style: TextStyle(
                        fontSize: 16,
                        color: _esModoOscuro ? Colors.white : Colors.black87
                      ),
                    ),
                    
                    Switch(
                      value: _esModoOscuro,
                      onChanged: (bool valor) {
                        setState(() {
                          _esModoOscuro = valor;
                        });
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),

              // CONTAINER: Bloque dedicado al Contador Dinámico
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.analytics, color: Colors.indigo, size: 40),
                    const SizedBox(height: 10),
                    const Text(
                      'Clicks acumulados:',
                      style: TextStyle(fontSize: 16, color: Colors.indigo),
                    ),
                    Text(
                      '$_contador',
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _incrementarContador,
                      icon: const Icon(Icons.add),
                      label: const Text('Incrementar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _esModoOscuro ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  children: [
                    TextField(
                      style: TextStyle(color: _esModoOscuro ? Colors.white : Colors.black87),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Escribe algo aquí abajo',
                        hintText: 'Introduce tu texto...',
                        prefixIcon: Icon(Icons.edit),
                      ),
                      onChanged: (texto) {
                        setState(() {
                          _textoUsuario = texto; 
                        });
                      },
                    ),
                    const SizedBox(height: 15),
                    Text(
                      'Lo que estás escribiendo:',
                      style: TextStyle(fontWeight: FontWeight.bold, color: _esModoOscuro ? Colors.grey[400] : Colors.grey[600]),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _textoUsuario.isEmpty ? '(Caja vacía)' : _textoUsuario,
                      style: TextStyle(
                        fontSize: 18, 
                        fontStyle: FontStyle.italic, 
                        color: Colors.purple,
                        backgroundColor: Colors.purple.withOpacity(0.05)
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),

      // FLOATINGACTIONBUTTON: Botón flotante clásico del Scaffold en la esquina inferior
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Muestra una pequeña alerta al presionar
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('¡Presionaste el botón flotante del Scaffold!')),
          );
        },
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.bookmark),
      ),
    );
  }
}