import 'dart:io';
void main() {
  // Lista para almacenar los productos (cada producto es un mapa)
  List<Map<String, dynamic>> productos = [];
  
  // Variable para controlar el bucle principal
  bool ejecutando = true;
  
  print('=== Gestión de Catálogo de Productos ===');
  
  // Bucle principal del programa
  while (ejecutando) {
    // Mostrar menú principal
    print('\nMenú Principal:');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    stdout.write('Seleccione una opción: ');
    
    // Leer la opción del usuario
    String? opcion = stdin.readLineSync();
    
    // Procesar la opción con switch-case
    switch (opcion) {
      case '1': // Agregar producto
        agregarProducto(productos);
        break;
      
      case '2': // Listar productos
        listarProductos(productos);
        break;
      
      case '3': // Actualizar producto
        actualizarProducto(productos);
        break;
      
      case '4': // Eliminar producto
        eliminarProducto(productos);
        break;
      
      case '5': // Salir
        ejecutando = false;
        print('Saliendo del programa...');
        break;
      
      default:
        print('\nOpcion no válida. Por favor, seleccione una opción del 1 al 5.');
    }
  }
}

// Función para agregar un nuevo producto
void agregarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Agregar Producto ---');
  
  // Solicitar datos del producto
  stdout.write('Nombre del producto: ');
  String? nombre = stdin.readLineSync();
  
  // Validar que el nombre no esté vacío
  while (nombre == null || nombre.isEmpty) {
    print('El nombre no puede estar vacío.');
    stdout.write('Nombre del producto: ');
    nombre = stdin.readLineSync();
  }
  
  // Solicitar precio con validación
  double? precio;
  while (precio == null) {
    stdout.write('Precio del producto: ');
    String? precioInput = stdin.readLineSync();
    try {
      precio = double.parse(precioInput!);
      if (precio <= 0) {
        print('El precio debe ser mayor que cero.');
        precio = null;
      }
    } catch (e) {
      print('Por favor, ingrese un número válido para el precio.');
    }
  }
  
  // Solicitar cantidad con validación
  int? cantidad;
  while (cantidad == null) {
    stdout.write('Cantidad disponible: ');
    String? cantidadInput = stdin.readLineSync();
    try {
      cantidad = int.parse(cantidadInput!);
      if (cantidad < 0) {
        print('La cantidad no puede ser negativa.');
        cantidad = null;
      }
    } catch (e) {
      print('Por favor, ingrese un número entero válido para la cantidad.');
    }
  }
  
  // Crear el mapa del producto y agregarlo a la lista
  Map<String, dynamic> producto = {
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  };
  
  productos.add(producto);
  print('\nProducto "$nombre" agregado exitosamente!');
}

// Función para listar todos los productos
void listarProductos(List<Map<String, dynamic>> productos) {
  print('\n--- Lista de Productos ---');
  
  if (productos.isEmpty) {
    print('No hay productos registrados.');
    return;
  }
  
  // Mostrar cada producto con su índice
  for (int i = 0; i < productos.length; i++) {
    Map<String, dynamic> producto = productos[i];
    print('${i + 1}. ${producto['nombre']} - '
          'Precio: \$${producto['precio'].toStringAsFixed(2)} - '
          'Cantidad: ${producto['cantidad']}');
  }
}

// Función para actualizar un producto existente
void actualizarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Actualizar Producto ---');
  
  if (productos.isEmpty) {
    print('No hay productos para actualizar.');
    return;
  }
  
  // Mostrar lista de productos para selección
  listarProductos(productos);
  
  // Solicitar índice del producto a actualizar
  int? indice;
  while (indice == null || indice < 1 || indice > productos.length) {
    stdout.write('\nSeleccione el número del producto a actualizar: ');
    String? indiceInput = stdin.readLineSync();
    try {
      indice = int.parse(indiceInput!);
      if (indice < 1 || indice > productos.length) {
        print('Por favor, ingrese un número entre 1 y ${productos.length}.');
      }
    } catch (e) {
      print('Por favor, ingrese un número válido.');
    }
  }
  
  // Obtener el producto seleccionado
  Map<String, dynamic> producto = productos[indice - 1];
  print('\nActualizando producto: ${producto['nombre']}');
  
  // Solicitar nuevos datos (mantener los actuales si no se ingresan nuevos)
  stdout.write('Nuevo nombre (actual: ${producto['nombre']}): ');
  String? nuevoNombre = stdin.readLineSync();
  if (nuevoNombre != null && nuevoNombre.isNotEmpty) {
    producto['nombre'] = nuevoNombre;
  }
  
  // Solicitar nuevo precio
  double? nuevoPrecio;
  while (nuevoPrecio == null) {
    stdout.write('Nuevo precio (actual: ${producto['precio']}): ');
    String? precioInput = stdin.readLineSync();
    if (precioInput == null || precioInput.isEmpty) {
      break; // Mantener el precio actual
    }
    try {
      nuevoPrecio = double.parse(precioInput);
      if (nuevoPrecio <= 0) {
        print('El precio debe ser mayor que cero.');
        nuevoPrecio = null;
      } else {
        producto['precio'] = nuevoPrecio;
      }
    } catch (e) {
      print('Por favor, ingrese un número válido para el precio.');
    }
  }
  
  // Solicitar nueva cantidad
  int? nuevaCantidad;
  while (nuevaCantidad == null) {
    stdout.write('Nueva cantidad (actual: ${producto['cantidad']}): ');
    String? cantidadInput = stdin.readLineSync();
    if (cantidadInput == null || cantidadInput.isEmpty) {
      break; // Mantener la cantidad actual
    }
    try {
      nuevaCantidad = int.parse(cantidadInput);
      if (nuevaCantidad < 0) {
        print('La cantidad no puede ser negativa.');
        nuevaCantidad = null;
      } else {
        producto['cantidad'] = nuevaCantidad;
      }
    } catch (e) {
      print('Por favor, ingrese un número entero válido para la cantidad.');
    }
  }
  
  print('\nProducto actualizado exitosamente!');
}

// Función para eliminar un producto
void eliminarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- Eliminar Producto ---');
  
  if (productos.isEmpty) {
    print('No hay productos para eliminar.');
    return;
  }
  
  // Mostrar lista de productos para selección
  listarProductos(productos);
  
  // Solicitar índice del producto a eliminar
  int? indice;
  while (indice == null || indice < 1 || indice > productos.length) {
    stdout.write('\nSeleccione el número del producto a eliminar: ');
    String? indiceInput = stdin.readLineSync();
    try {
      indice = int.parse(indiceInput!);
      if (indice < 1 || indice > productos.length) {
        print('Por favor, ingrese un número entre 1 y ${productos.length}.');
      }
    } catch (e) {
      print('Por favor, ingrese un número válido.');
    }
  }
  
  // Obtener el nombre del producto antes de eliminarlo para el mensaje
  String nombreProducto = productos[indice - 1]['nombre'];
  
  // Eliminar el producto
  productos.removeAt(indice - 1);
  print('\nProducto "$nombreProducto" eliminado exitosamente!');
}