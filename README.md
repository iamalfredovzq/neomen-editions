# NEOMEN / N-Stars — Editions 01

Two standalone creative tools for editorial and talent teams. Download either HTML file and open it locally. Spanish UI, no tracking, no backend, no dependencies. MIT.

## NEOMEN · Cover Lab

[Descargar Cover Lab](https://github.com/iamalfredovzq/neomen-editions/raw/refs/heads/main/NEOMEN-Cover-Lab.html)

1. Abre la copia descargada. El visor de código de GitHub no ejecuta la herramienta.
2. Cambia la semilla y la paleta o elige un JPG, PNG o WebP propio. Arrastra sobre la portada para ajustar el encuadre.
3. Usa / en el titular para definir hasta tres líneas. Ajusta los créditos antes de publicar. Prueba Manifiesto, Archivo y Margen.
4. Exporta un PNG de 1080 px de ancho o una tira de las tres propuestas de 3240 px. Revisa la legibilidad y los márgenes antes de publicar. El texto se adapta al espacio disponible y los tipos de letra dependen del equipo.

Las esculturas se dibujan en Canvas con una curva tridimensional paramétrica, proyección, ordenación por profundidad y gradientes. La semilla controla la geometría.

## N-Stars · Casting Room

[Descargar Casting Room](https://github.com/iamalfredovzq/neomen-editions/raw/refs/heads/main/N-Stars-Casting-Room.html)

El ejemplo es ficticio. Con los valores iniciales hay 17 combinaciones viables. Noa, Cruz y Dani suman $81,000 MXN antes de IVA. Sube la prioridad de deporte, cambia el número de plazas o fija un perfil y compara la selección.

Usa el editor para especificar entre 1 y 20 perfiles y elegir de 1 a 5. Se descartan exclusiones, incompatibilidades exactas de categoría, equipos que excedan el presupuesto y perfiles por debajo del mínimo de audiencia mexicana. La búsqueda es exhaustiva. Cada eje aporta 60% del promedio más 40% del máximo, ponderado por la prioridad relativa del brief. Los empates a tres decimales favorecen el menor costo.

Las afinidades y tarifas son datos manuales. No hay predicción de ventas, validación de disponibilidad ni comprobación automática de contratos o sinónimos. Verifica los derechos, acuerdos y restricciones con cada persona antes de compartir propuestas. La impresión es para uso interno y contiene tarifas. Guardar JSON exporta datos privados en texto plano. No los subas a GitHub.

## Contribuir

Node 20+ para correr `node test.cjs`. Para pruebas de interfaz usa `bash browser-test.sh` con Google Chrome en Linux. Reporta pasos y resultados con datos ficticios. No adjuntes fotos privadas, acuerdos ni cifras de campañas.

Más herramientas en [NEOMEN Open Source](https://github.com/iamalfredovzq/neomen-open-source).
