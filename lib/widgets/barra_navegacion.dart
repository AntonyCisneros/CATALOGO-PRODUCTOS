import 'package:flutter/material.dart';

class BarraNavegacion extends StatelessWidget {
  final int indiceActual;
  final Function(int) onTap;

  const BarraNavegacion({
    super.key,
    required this.indiceActual,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: cs.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      // ROW: Organiza los botones horizontalmente
      child: Row(
        children: [
          // EXPANDED: Cada botón ocupa el mismo espacio
          _buildBotonNav(0, Icons.home, 'Inicio', cs),
          _buildBotonNav(1, Icons.search, 'Buscar', cs),
          _buildBotonNav(2, Icons.favorite, 'Favoritos', cs),
          _buildBotonNav(3, Icons.shopping_cart, 'Carrito', cs),
          _buildBotonNav(4, Icons.person, 'Perfil', cs),
        ],
      ),
    );
  }

  Widget _buildBotonNav(int indice, IconData icono, String label, ColorScheme cs) {
    final bool estaActivo = indice == indiceActual;
    
    // EXPANDED: Distribuye el espacio equitativamente entre todos los botones
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(indice),
        child: Container(
          color: Colors.transparent,
          // COLUMN: Icono arriba, texto abajo
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icono,
                color: estaActivo ? cs.primary : cs.onSurfaceVariant,
                size: 26,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: estaActivo ? cs.primary : cs.onSurfaceVariant,
                  fontSize: 11,
                  fontWeight: estaActivo ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
