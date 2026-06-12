# Cambios realizados en el catalogo de productos

## 1. Pantalla de detalle de producto (`lib/screens/producto_detalle_screen.dart`)

### Archivo nuevo

Se creo una pantalla de detalle que muestra la informacion completa de un producto al hacer tap sobre una tarjeta en el grid.

### Widgets utilizados y su proposito

| Widget | Proposito |
|---|---|
| `Scaffold` | Estructura base de la pantalla con fondo gris claro |
| `Column` | Organiza la pantalla en dos secciones verticales: imagen (altura fija) y contenido (expandido) |
| `Stack` | Superpone widgets sobre la imagen del producto |
| `Positioned` | Ubica elementos en coordenadas especificas dentro del `Stack` |
| `FloatingActionButton.extended` | Boton flotante "Agregar al carrito" con icono y texto |
| `IconButton` | Boton de volver atras y boton de favorito (corazon) |
| `Container` | Badge de descuento, categoria, degradado inferior |
| `SingleChildScrollView` | Permite scroll en la seccion de informacion |
| `ElevatedButton.icon` | Boton "Comprar ahora" de ancho completo |
| `Divider` | Separador visual entre secciones |
| `Row` | Organiza iconos de especificaciones con su texto |

### Estructura del Stack sobre la imagen

```dart
Stack(
  children: [
    // Capa 0: Imagen del producto (Container + Icon)
    imagenProducto,
    // Capa 1: Degradado blanco en la parte inferior
    degradado,
    // Capa 2: Boton volver atras (arriba-izquierda)
    Positioned(top: ..., left: ..., child: botonVolver),
    // Capa 3: Badge de descuento -20% (arriba-derecha)
    Positioned(top: ..., right: ..., child: badgeDescuento),
    // Capa 4: Icono de favorito (abajo del badge)
    Positioned(top: ..., right: ..., child: iconoFavorito),
    // Capa 5: Boton flotante "Agregar al carrito" (abajo-derecha)
    Positioned(bottom: ..., right: ..., child: fabCarrito),
  ],
)
```

Las capas se renderizan en orden: la primera en la lista se dibuja al fondo, la ultima al frente.

### Navegacion desde ProductoCard

Se modifico `lib/widgets/producto_card.dart` para navegar al detalle:

- Se envuelve el `Container` existente con un `GestureDetector`
- `onTap` ejecuta `Navigator.push()` con `MaterialPageRoute` hacia `ProductoDetalleScreen`
- Se pasa el objeto `Producto` completo para que la pantalla de detalle muestre sus datos

---

## 2. Sidebar responsivo en desktop (`lib/screens/home_screen.dart`)

### Layout condicional segun ancho de pantalla

`_buildContenidoPrincipal()` ahora utiliza `LayoutBuilder` para decidir el layout:

- **Ancho >= 900px (desktop)**: Layout en `Row` con sidebar fijo de 250px + contenido expandido
- **Ancho < 900px (movil/tablet)**: Layout actual en `Column` con categorias horizontales

### Metodo `_buildSidebar()`

Nuevo metodo que construye una barra lateral con:

- `Container` de 250px de ancho, fondo blanco
- Titulo "Categorias" con `Padding`
- `Divider` como separador
- Lista de `ListTile` generados con `List.generate`
- Cada `ListTile` tiene:
  - `leading`: Icono representativo de la categoria
  - `title`: Nombre de la categoria
  - `selected`: Estado visual activo (fondo azul claro)
  - `selectedTileColor`: Color de fondo cuando esta seleccionado
  - `shape`: Bordes redondeados

### Uso de Spread Operator (`...`)

```dart
Column(
  children: [
    titulo,
    divider,
    ...List.generate(4, (index) => ListTile(...)),
  ],
)
```

El operador `...` expande los elementos de la lista dentro de `children`, evitando tener que escribir cada `ListTile` manualmente.

---

## 3. Filtrado por categoria

### Estado y logica

Se agrego una variable de estado `_categoriaSeleccionada` (indice de la categoria activa):

```dart
int _categoriaSeleccionada = 0; // 0 = "Todos"
```

### Getter `_productosFiltrados`

```dart
List<Producto> get _productosFiltrados {
  if (_categoriaSeleccionada == 0) return productosEjemplo;
  final categorias = ['Todos', 'Electronica', 'Fotografia', 'Accesorios'];
  final categoria = categorias[_categoriaSeleccionada];
  return productosEjemplo.where((p) => p.categoria == categoria).toList();
}
```

Logica:
- Si el indice es 0 ("Todos"), retorna todos los productos
- Si no, obtiene el nombre de la categoria y filtra con `.where()` los productos cuya propiedad `categoria` coincida

### Sincronizacion sidebar y categorias horizontales

Ambos metodos (`_buildSidebar` y `_buildCategorias`) comparten la misma variable `_categoriaSeleccionada`:

- La seleccion visual depende de `index == _categoriaSeleccionada`
- Al hacer tap en cualquier categoria (sidebar o toolbar horizontal), se ejecuta `setState` actualizando el indice
- `_buildGridProductos` usa `_productosFiltrados` en lugar de `productosEjemplo` para el `itemCount` y el `itemBuilder`

### Flujo de filtrado

```
Usuario toca "Electronica" (indice 1)
  -> setState({ _categoriaSeleccionada = 1 })
  -> Flutter reconstruye el widget
  -> _productosFiltrados filtra por p.categoria == 'Electronica'
  -> _buildGridProductos renderiza solo 3 productos
  -> Sidebar y toolbar muestran "Electronica" como seleccionado (azul)
```

---

## Resumen de archivos modificados

| Archivo | Tipo de cambio |
|---|---|
| `lib/screens/producto_detalle_screen.dart` | Creado (nuevo archivo) |
| `lib/widgets/producto_card.dart` | Modificado (navegacion en onTap) |
| `lib/screens/home_screen.dart` | Modificado (sidebar + filtrado) |
