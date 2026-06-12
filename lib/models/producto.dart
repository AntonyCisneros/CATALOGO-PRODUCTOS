class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagenUrl;
  final String categoria;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagenUrl,
    required this.categoria,
  });
}

// Datos de ejemplo 
List<Producto> productosEjemplo = [
  Producto(
    id: '1',
    nombre: 'Laptop Pro',
    descripcion: 'Laptop de alto rendimiento, ideal para desarrollo, diseno y gaming. Equipada con procesador de ultima generacion, 16GB RAM y SSD de 512GB.',
    precio: 1299.99,
    imagenUrl: 'https://images.unsplash.com/photo-1502783167913-8e718e555a06?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '2',
    nombre: 'Auriculares BT',
    descripcion: 'Auriculares inalambricos bluetooth con cancelacion de ruido activa, 30 horas de bateria, almohadillas de espuma viscoelastica y sonido Hi-Res.',
    precio: 89.99,
    imagenUrl: 'https://images.unsplash.com/photo-1578517581165-61ec5ab27a19?q=80&w=1043&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '3',
    nombre: 'Smartwatch',
    descripcion: 'Reloj inteligente resistente al agua con GPS, monitor cardiaco, oxigeno en sangre, analisis de sueno y pantalla AMOLED siempre encendida.',
    precio: 249.99,
    imagenUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&h=600&fit=crop',
    categoria: 'Electrónica',
  ),
  Producto(
    id: '4',
    nombre: 'Cámara Digital',
    descripcion: 'Camara mirrorless profesional con sensor full-frame de 24.2 MP, grabacion 4K a 60fps, estabilizacion de 5 ejes, enfoque automatico con deteccion ocular.',
    precio: 599.99,
    imagenUrl: 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=800&h=600&fit=crop',
    categoria: 'Fotografía',
  ),
  Producto(
    id: '5',
    nombre: 'Teclado Mecánico',
    descripcion: 'Teclado gaming mecanico RGB con switches Cherry MX, retroiluminacion personalizable por tecla, reposamunecas magnetico y construccion en aluminio.',
    precio: 129.99,
    imagenUrl: 'https://images.unsplash.com/photo-1763136469657-d4e9aea1522f?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
  ),
  Producto(
    id: '6',
    nombre: 'Mouse Inalámbrico',
    descripcion: 'Mouse ergonomico inalambrico con sensor de 16000 DPI, 70 horas de bateria recargable, 8 botones programables y rueda de desplazamiento infinito.',
    precio: 49.99,
    imagenUrl: 'https://images.unsplash.com/photo-1527814050087-3793815479db?q=80&w=1028&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
  ),
];
