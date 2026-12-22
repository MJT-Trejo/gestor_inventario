# Gestor de inventario

## Propósito

Este proyecto busca ofrecer a comerciantes locales una herramienta sencilla para
administrar su inventario y llevar un registro claro de los movimientos de stock.
El sistema permitirá controlar las existencias disponibles y conservar un
historial confiable de los cambios realizados.

Entre las operaciones previstas se encuentran:

- Registrar la entrada de stock.
- Reducir las existencias disponibles.
- Añadir nuevos productos al inventario.
- Dar de baja productos mediante una baja lógica.

La baja lógica marcará un producto como inactivo sin eliminarlo de la base de
datos. De este modo, se conservarán las referencias necesarias para mantener la
consistencia del historial de movimientos.

## Estado actual

El proyecto se encuentra **en desarrollo**, en una etapa inicial. El **esquema
inicial de la base de datos está preparado** para gestionar los productos, sus
existencias y los movimientos de stock. **Todavía no hay una aplicación
implementada**; el desarrollo de sus funcionalidades comenzará más adelante.