# myapp

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Prompt 

Hola Gemini Ayúdame a armar una pantalla para una mueblería. Quiero que la puedas correr en DartPad sin problemas. Estos son los detalles que necesito que sigas:

1. La base de todo:

Crea un StatelessWidget con un Scaffold.

Ponle un AppBar que diga "Mueblería Carrasco" centrado. Usa un fondo gris oscuro (como Colors.blueGrey[900]) y letras blancas.

El fondo de la pantalla debe ser un gris clarito (Colors.grey[300]).

2. Cómo quiero las tarjetas (Card):

Usa un ListView.builder para mostrar 5 tarjetas.

Las tarjetas deben tener un color azul grisáceo (usa Colors.blueGrey[700] o #455A64).

Ponle bordes redondeados bonitos con un radio de 12.

Asegúrate de que al tocarlas (onTap), impriman el título en la consola.

3. Qué va dentro de cada tarjeta (ListTile):

A LA IZQUIERDA (Leading): ¡Aquí está lo importante! Crea un espacio medianamente grande (80x80 px) para la imagen.

Usa un contenedor con bordes redondeados (borderRadius: 10).

Ponle la imagen que te doy más abajo usando Image.network.

Asegúrate de que la imagen llene todo el espacio (fit: BoxFit.cover).

Pro Tip: Agrega un pequeño círculo de carga (CircularProgressIndicator) mientras la imagen baja de internet.

AL CENTRO (Title & Subtitle):

El Título debe ser blanco, en negrita (bold), y de tamaño 17.

El Subtítulo debe ser blanco, pero con una opacidad del 70% (white70), para que sea más legible.

A LA DERECHA (Trailing): ¡Nada! Déjalo vacío, sin iconos ni flechas.

4. Estos son los datos para las 5 tarjetas (Copia y pega esto):

Tarjeta 1: Título: "Muebleria Carrasco", Subtítulo: "Calidad y elegancia para tu hogar.", Imagen: https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/logo.PNG

Tarjeta 2: Título: "Catálogo", Subtítulo: "Explora nuestra colección 2026.", Imagen: https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/sof.jfif

Tarjeta 3: Título: "Empleados", Subtítulo: "Gestión de personal y nómina.", Imagen: https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/emple1.jfif

Tarjeta 4: Título: "Sucursales", Subtítulo: "Encuentra tu tienda más cercana.", Imagen: https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/sucursales1.jfif

Tarjeta 5: Título: "Servicios", Subtítulo: "Mantenimiento, armado y envíos.", Imagen: https://raw.githubusercontent.com/Carrasco07/Imagenes_Flutter/refs/heads/main/servicio1.jfif

## Web 💻

![alt text](image.png)

## Android 📱

![alt text](image-1.png)