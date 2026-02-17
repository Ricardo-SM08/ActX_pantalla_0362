import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MySelfCar',
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.purple,
      ),
      home: const MySelfCarHomeScreen(),
    );
  }
}

class MySelfCarHomeScreen extends StatefulWidget {
  const MySelfCarHomeScreen({super.key});

  @override
  State<MySelfCarHomeScreen> createState() => _MySelfCarHomeScreenState();
}

class _MySelfCarHomeScreenState extends State<MySelfCarHomeScreen> {
  
  // ==========================================
  // 1. AQUÍ ESTÁN TUS DATOS Y URLs DE IMÁGENES
  // ==========================================
  
  // Lista de AUTOS (Puedes agregar más copiando la estructura {})
  final List<Map<String, String>> listaAutos = [
    {
      "titulo": "Ford Mustang GT",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/mustang.jpg",
      "desc": "Motor V8, 450 HP. El clásico americano.",
      "spec": "Año: 2024"
    },
    {
      "titulo": "Charger Dodge",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/charger.jpg",
      "desc": "Diseño aerodinámico y gran potencia.",
      "spec": "Año: 2023"
    },
    {
      "titulo": "Nissan GT-R",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/r35.jpg",
      "desc": "El superdeportivo japonés por excelencia.",
      "spec": "Año: 2024"
    },
    {
      "titulo": "Nissan Gt R33",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/download.jpg",
      "desc": "Compacto deportivo y versátil.",
      "spec": "Año: 1985"
    },
    // Agrega más autos aquí...
  ];

  // Lista de PIEZAS/REFACCIONES
  final List<Map<String, String>> listaPiezas = [
    {
      "titulo": "Aceite para Motor",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/aceite_carro.jpg",
      "desc": "Alta durabilidad y voltaje estable.",
      "spec": "12V - 140A"
    },
    {
      "titulo": "Filtro Aceite",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/filtro.jpg",
      "desc": "Acero ventilado para alto rendimiento.",
      "spec": "Cerámico"
    },
    {
      "titulo": "Rines",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/rines.jpg",
      "desc": "Larga vida útil sin mantenimiento.",
      "spec": "700 CCA"
    },
    {
      "titulo": "Motor v8",
      "url": "https://raw.githubusercontent.com/Ricardo-SM08/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/motor_v8.jpg",
      "desc": "Mejora la entrada de aire al motor.",
      "spec": "Alto Flujo"
    },
  ];

  // ==========================================
  // LÓGICA
  // ==========================================

  // Controla cuántos autos se ven al inicio
  int _cantidadAutosVisibles = 2;

  void _cargarMasAutos() {
    setState(() {
      // Si hay más autos en la lista, mostramos 2 más
      if (_cantidadAutosVisibles < listaAutos.length) {
        _cantidadAutosVisibles += 2;
        // Nos aseguramos de no pasarnos del total
        if (_cantidadAutosVisibles > listaAutos.length) {
          _cantidadAutosVisibles = listaAutos.length;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      // --- ENCABEZADO (AppBar) ---
      appBar: AppBar(
        backgroundColor: const Color(0xFFDCD0FF), // Lila
        elevation: 0,
        title: const Text(
          'MySelfCar',
          style: TextStyle(
            color: Colors.black,
            fontFamily: 'Cursive', 
            fontStyle: FontStyle.italic, // Simula cursiva
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        actions: [
          // Menú Hamburguesa (Derecha)
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black, size: 30),
            onPressed: () { debugPrint("Menú Click"); },
          ),
          const SizedBox(width: 10),
        ],
      ),

      // --- BODY ---
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              // 1. BARRA DE BÚSQUEDA
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Buscar auto o pieza...",
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              
              const Text("Nuestros Autos", 
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // 2. GRID DE AUTOS (Dinámico desde la lista)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.60, // Ajusta altura de tarjeta
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                // Usamos la variable de control
                itemCount: _cantidadAutosVisibles, 
                itemBuilder: (context, index) {
                  final auto = listaAutos[index];
                  return _construirTarjetaProducto(
                    titulo: auto["titulo"]!,
                    imagenUrl: auto["url"]!,
                    descripcion: auto["desc"]!,
                    especificacion: auto["spec"]!,
                    esAuto: true,
                  );
                },
              ),

              // 3. BOTÓN "MÁS..."
              // Solo se muestra si hay más autos por cargar
              if (_cantidadAutosVisibles < listaAutos.length)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20.0),
                    child: ElevatedButton(
                      onPressed: _cargarMasAutos,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                      ),
                      child: const Text("Más..."),
                    ),
                  ),
                ),

              const SizedBox(height: 10),

              // 4. SEPARADOR
              const Divider(color: Colors.black54, thickness: 1.5),
              const SizedBox(height: 20),

              const Text("Refacciones", 
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // 5. GRID DE PIEZAS (Dinámico desde la lista)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.60,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: listaPiezas.length,
                itemBuilder: (context, index) {
                  final pieza = listaPiezas[index];
                  return _construirTarjetaProducto(
                    titulo: pieza["titulo"]!,
                    imagenUrl: pieza["url"]!,
                    descripcion: pieza["desc"]!,
                    especificacion: pieza["spec"]!,
                    esAuto: false,
                  );
                },
              ),
              
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET TARJETA (Container dentro de Container) ---
  Widget _construirTarjetaProducto({
    required String titulo, 
    required String imagenUrl,
    required String descripcion,
    required String especificacion,
    required bool esAuto, 
  }) {
    return Container(
      // Contenedor Exterior
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Contenedor de la Imagen
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(imagenUrl),
                  fit: BoxFit.cover,
                  // Si falla la carga de la imagen, muestra error suave
                  onError: (exception, stackTrace) {},
                ),
              ),
              // Icono de respaldo si la imagen falla al cargar
              child: Image.network(
                  imagenUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.broken_image, color: Colors.grey[400]);
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(child: CircularProgressIndicator(color: Colors.purple[100]));
                  },
                ),
            ),
          ),
          
          // 2. Información
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título
                  Text(
                    titulo,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 4),

                  // Lista de especificaciones (Puntos)
                  Row(
                    children: [
                      Icon(Icons.circle, size: 6, color: Colors.purple[400]),
                      const SizedBox(width: 4),
                      Text(especificacion, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Breve descripción
                  Text(
                    descripcion,
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}