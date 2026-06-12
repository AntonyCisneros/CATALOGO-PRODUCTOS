import 'package:flutter/material.dart';
import '../models/producto.dart';
import '../widgets/producto_card.dart';
import '../widgets/barra_navegacion.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTema;

  const HomeScreen({super.key, required this.onToggleTema});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _indiceNavegacion = 0;
  int _categoriaSeleccionada = 0;
  final Set<String> _favoritos = {};

  void _toggleFavorito(String id) {
    setState(() {
      if (_favoritos.contains(id)) {
        _favoritos.remove(id);
      } else {
        _favoritos.add(id);
      }
    });
  }

  List<Producto> get _productosFiltrados {
    if (_categoriaSeleccionada == 0) return productosEjemplo;
    final categorias = ['Todos', 'Electrónica', 'Fotografía', 'Accesorios'];
    final categoria = categorias[_categoriaSeleccionada];
    return productosEjemplo.where((p) => p.categoria == categoria).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerLow,
      appBar: _buildAppBar(context),
      // COLUMN: Estructura principal vertical
      body: Column(
        children: [
          // Contenido principal (se expande)
          Expanded(
            child: _buildContenidoPrincipal(),
          ),
          // Barra de navegación (altura fija)
          BarraNavegacion(
            indiceActual: _indiceNavegacion,
            onTap: (indice) {
              setState(() {
                _indiceNavegacion = indice;
              });
            },
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    // MEDIAQUERY: Obtener información del dispositivo
    final screenWidth = MediaQuery.of(context).size.width;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    
    return AppBar(
      backgroundColor: cs.surface,
      elevation: 0,
      // ROW dentro del título para layout horizontal
      title: Row(
        children: [
          Icon(Icons.store, color: cs.primary),
          const SizedBox(width: 8),
          Text(
            'Mi Tienda',
            style: TextStyle(
              color: cs.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Mostrar ancho de pantalla (para debug/aprendizaje)
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${screenWidth.toInt()}px',
              style: TextStyle(
                color: cs.onPrimaryContainer,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.notifications_outlined, color: cs.onSurface),
          onPressed: () {},
        ),
        IconButton(
          icon: Icon(
            Theme.of(context).brightness == Brightness.light
                ? Icons.dark_mode
                : Icons.light_mode,
            color: cs.onSurface,
          ),
          onPressed: widget.onToggleTema,
        ),
      ],
    );
  }

  Widget _buildContenidoPrincipal() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 900) {
          // Desktop: layout en Row con sidebar
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSidebar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildEncabezado(),
                      const SizedBox(height: 20),
                      Text(
                        'Productos Destacados',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildGridProductos(),
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        final cs = Theme.of(context).colorScheme;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildEncabezado(),
              const SizedBox(height: 20),
              _buildCategorias(),
              const SizedBox(height: 20),
              Text(
                'Productos Destacados',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 16),
              _buildGridProductos(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebar() {
    final categorias = ['Todos', 'Electrónica', 'Fotografía', 'Accesorios'];
    final iconos = [
      Icons.grid_view,
      Icons.devices,
      Icons.camera_alt,
      Icons.headphones,
    ];
    final cs = Theme.of(context).colorScheme;

    return Container(
      width: 250,
      color: cs.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            child: Text(
              'Categorías',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: cs.onSurface,
              ),
            ),
          ),
          Divider(color: cs.surfaceContainerHighest, height: 1),
          ...List.generate(categorias.length, (index) {
            final esSeleccionado = index == _categoriaSeleccionada;
            return ListTile(
              leading: Icon(
                iconos[index],
                color: esSeleccionado ? cs.primary : cs.onSurfaceVariant,
                size: 22,
              ),
              title: Text(
                categorias[index],
                style: TextStyle(
                  fontWeight: esSeleccionado ? FontWeight.bold : FontWeight.normal,
                  color: esSeleccionado ? cs.primary : cs.onSurface,
                  fontSize: 14,
                ),
              ),
              selected: esSeleccionado,
              selectedTileColor: cs.primary.withOpacity(0.12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              onTap: () {
                setState(() {
                  _categoriaSeleccionada = index;
                });
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildEncabezado() {
    // LAYOUTBUILDER: Construye UI según el espacio disponible
    return LayoutBuilder(
      builder: (context, constraints) {
        // Si el ancho es mayor a 600px, mostrar en ROW
        if (constraints.maxWidth > 600) {
          return Row(
            children: [
              Expanded(child: _buildBannerPrincipal()),
              const SizedBox(width: 16),
              Expanded(child: _buildBannerSecundario()),
            ],
          );
        }
        // Si no, mostrar solo el banner principal
        return _buildBannerPrincipal();
      },
    );
  }

  Widget _buildBannerPrincipal() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[700]!, Colors.blue[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      // STACK: Texto superpuesto sobre el fondo
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '¡Ofertas de Temporada!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Hasta 50% de descuento',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Ver ofertas'),
                ),
              ],
            ),
          ),
          // Icono decorativo posicionado
          Positioned(
            right: 20,
            bottom: 20,
            child: Icon(
              Icons.local_offer,
              size: 80,
              color: Colors.white.withOpacity(0.3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerSecundario() {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.orange[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_shipping, size: 40, color: Colors.orange[700]),
            const SizedBox(height: 8),
            Text(
              'Envío Gratis',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.orange[900],
              ),
            ),
            Text(
              'En compras +\$50',
              style: TextStyle(color: Colors.orange[700]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorias() {
    final categorias = ['Todos', 'Electrónica', 'Fotografía', 'Accesorios'];
    final cs = Theme.of(context).colorScheme;
    
    return SizedBox(
      height: 40,
      // ROW con scroll horizontal
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categorias.length,
        itemBuilder: (context, index) {
          final esSeleccionado = index == _categoriaSeleccionada;
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _categoriaSeleccionada = index;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: esSeleccionado ? cs.primary : cs.surface,
                foregroundColor: esSeleccionado ? cs.onPrimary : cs.onSurface,
                elevation: esSeleccionado ? 2 : 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: esSeleccionado ? cs.primary : cs.outlineVariant,
                  ),
                ),
              ),
              child: Text(categorias[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridProductos() {
    // LAYOUTBUILDER: Determinar número de columnas según el ancho
    return LayoutBuilder(
      builder: (context, constraints) {
        // Calcular columnas según el ancho disponible
        int columnas;
        double childAspectRatio;
        
        if (constraints.maxWidth >= 1200) {
          // Desktop grande: 4 columnas
          columnas = 4;
          childAspectRatio = 0.75;
        } else if (constraints.maxWidth >= 900) {
          // Desktop: 3 columnas
          columnas = 3;
          childAspectRatio = 0.75;
        } else if (constraints.maxWidth >= 600) {
          // Tablet: 3 columnas
          columnas = 3;
          childAspectRatio = 0.7;
        } else {
          // Móvil: 2 columnas
          columnas = 2;
          childAspectRatio = 0.65;
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columnas,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: childAspectRatio,
          ),
          itemCount: _productosFiltrados.length,
          itemBuilder: (context, index) {
            final producto = _productosFiltrados[index];
            return ProductoCard(
              producto: producto,
              esFavorito: _favoritos.contains(producto.id),
              onToggleFavorito: () => _toggleFavorito(producto.id),
            );
          },
        );
      },
    );
  }
}

