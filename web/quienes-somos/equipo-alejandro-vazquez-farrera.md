# Equipo – Alejandro Vázquez Farrera (wilco.es/quienes-somos/)

Tarjeta nueva para el apartado **COHESIÓN / equipo**, a la derecha de Jesús Pombo Lanza.
Sustituye a la tarjeta provisional "Próximamente – estará aquí nuestro equipo" (logo Wilco).

## Datos de la tarjeta

| Campo | ES | EN |
|---|---|---|
| Foto | `alejandro-vazquez-farrera.jpg` (400×400, cuadrada, igual formato que la de Jesús) | ídem |
| Texto alternativo | Alejandro Vázquez Farrera | Alejandro Vázquez Farrera |
| Nombre (negrita) | Alejandro Vázquez Farrera | Alejandro Vázquez Farrera |
| Cargo | Asesor de Creación de Valor y Search Funds | Value Creation and Search Fund Advisor |
| LinkedIn | https://www.linkedin.com/in/alejandrovf/ | ídem |

El parámetro `?isSelfProfile=false` de la URL facilitada se ha eliminado: es un parámetro de sesión de LinkedIn y no hace falta para el enlace público.

## Pasos en WordPress

1. Medios → Añadir nuevo → subir `alejandro-vazquez-farrera.jpg` y rellenar el texto alternativo.
2. Páginas → Quiénes somos → editar con el mismo editor con el que se creó (Elementor/Gutenberg/etc.).
3. En la tarjeta "Próximamente": cambiar la imagen del logo por la foto, el título por el nombre y el subtítulo por el cargo.
   Lo más seguro es **duplicar la tarjeta de Jesús** (hereda tipografías, tamaños e icono de LinkedIn) y borrar la de "Próximamente".
4. Cambiar el enlace del icono de LinkedIn a la URL de arriba (abrir en pestaña nueva, `rel="noopener"`).
5. Si existe versión en inglés de la página, repetir con el cargo en inglés.
6. Actualizar y purgar la caché (plugin de caché / CDN).

## HTML de referencia (solo si el bloque es HTML personalizado)

Adaptar las clases a las que use la tarjeta de Jesús en el sitio.

```html
<div class="team-member">
  <img src="/wp-content/uploads/alejandro-vazquez-farrera.jpg"
       alt="Alejandro Vázquez Farrera" width="400" height="400">
  <p><strong>Alejandro Vázquez Farrera</strong><br>
     Asesor de Creación de Valor y Search Funds</p>
  <a href="https://www.linkedin.com/in/alejandrovf/" target="_blank" rel="noopener"
     aria-label="LinkedIn de Alejandro Vázquez Farrera">LinkedIn</a>
</div>
```
