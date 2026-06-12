import 'package:flutter/material.dart';
import '../models/producto.dart';

class ProductoDetalleScreen extends StatefulWidget {
  final Producto producto;
  final bool esFavorito;
  final VoidCallback onToggleFavorito;

  const ProductoDetalleScreen({
    super.key,
    required this.producto,
    this.esFavorito = false,
    required this.onToggleFavorito,
  });

  @override
  State<ProductoDetalleScreen> createState() => _ProductoDetalleScreenState();
}

class _ProductoDetalleScreenState extends State<ProductoDetalleScreen> {
  late bool _esFavorito;

  @override
  void initState() {
    super.initState();
    _esFavorito = widget.esFavorito;
  }

  @override
  void didUpdateWidget(ProductoDetalleScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.esFavorito != oldWidget.esFavorito) {
      _esFavorito = widget.esFavorito;
    }
  }

  void _toggleFavorito() {
    setState(() {
      _esFavorito = !_esFavorito;
    });
    widget.onToggleFavorito();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        children: [
          _buildImagenSection(context),
          Expanded(
            child: _buildInfoSection(context),
          ),
        ],
      ),
    );
  }

  Widget _buildImagenSection(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SizedBox(
      height: 380,
      width: double.infinity,
      child: Stack(
        children: [
          // Imagen del producto
          Image.network(
            widget.producto.imagenUrl,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: cs.surface,
                child: Icon(
                  _getIcono(widget.producto.nombre),
                  size: 140,
                  color: cs.onSurfaceVariant,
                ),
              );
            },
          ),

          // Degradado inferior
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    cs.surface.withOpacity(0),
                    cs.surface,
                  ],
                ),
              ),
            ),
          ),

          // Boton volver atras
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 12,
            child: Container(
              decoration: BoxDecoration(
                color: cs.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: cs.onSurface),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ),

          // Badge de descuento
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.red.withOpacity(0.3),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_offer, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    '-20%',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Icono de corazon (favorito)
          Positioned(
            top: MediaQuery.of(context).padding.top + 70,
            right: 12,
            child: Container(
              decoration: BoxDecoration(
                color: cs.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(
                  _esFavorito ? Icons.favorite : Icons.favorite_border,
                  color: _esFavorito ? Colors.red : cs.onSurface,
                ),
                onPressed: _toggleFavorito,
              ),
            ),
          ),

          // Boton flotante "Agregar al carrito"
          Positioned(
            bottom: 16,
            right: 16,
            child: FloatingActionButton.extended(
              onPressed: () {},
              backgroundColor: cs.primary,
              icon: Icon(Icons.add_shopping_cart, color: cs.onPrimary),
              label: Text(
                'Agregar al carrito',
                style: TextStyle(
                  color: cs.onPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categoria
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              widget.producto.categoria,
              style: TextStyle(
                color: cs.onPrimaryContainer,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Nombre del producto
          Text(
            widget.producto.nombre,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: cs.onSurface,
            ),
          ),

          const SizedBox(height: 8),

          // Precio
          Row(
            children: [
              Text(
                '\$${widget.producto.precio.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '\$${(widget.producto.precio * 1.25).toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 18,
                  color: cs.onSurfaceVariant,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Separador
          Divider(color: cs.outlineVariant),

          const SizedBox(height: 16),

          // Descripcion detallada
          Text(
            'Descripcion',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.producto.descripcion,
            style: TextStyle(
              fontSize: 15,
              color: cs.onSurfaceVariant,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 24),

          // Informacion adicional de ejemplo
          Text(
            'Especificaciones',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: cs.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          _buildEspecificacion(cs, Icons.check_circle, 'Garantia de 12 meses'),
          const SizedBox(height: 8),
          _buildEspecificacion(cs, Icons.local_shipping, 'Envio gratis en compras +50'),
          const SizedBox(height: 8),
          _buildEspecificacion(cs, Icons.verified, 'Producto original garantizado'),

          const SizedBox(height: 28),

          // Boton de compra adicional
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: cs.primary,
                foregroundColor: cs.onPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 2,
              ),
              icon: Icon(Icons.shopping_cart, color: cs.onPrimary),
              label: Text(
                'Comprar ahora',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: cs.onPrimary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildEspecificacion(ColorScheme cs, IconData icono, String texto) {
    return Row(
      children: [
        Icon(icono, size: 20, color: cs.primary),
        const SizedBox(width: 10),
        Text(
          texto,
          style: TextStyle(
            fontSize: 14,
            color: cs.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  IconData _getIcono(String nombre) {
    if (nombre.contains('Laptop')) return Icons.laptop;
    if (nombre.contains('Auriculares')) return Icons.headphones;
    if (nombre.contains('Smartwatch')) return Icons.watch;
    if (nombre.contains('Cámara')) return Icons.camera_alt;
    if (nombre.contains('Teclado')) return Icons.keyboard;
    if (nombre.contains('Mouse')) return Icons.mouse;
    return Icons.shopping_bag;
  }
}
