# Avance 12 de Diciembre — Modelo Físico de Base de Datos

**Alumno:** Gabriel Contreras Pérez  
**Matrícula:** 1913134h  
**Correo:** 1913134h@umich.mx  
**Materia:** Bases de Datos II — Facultad de Ingeniería Eléctrica (UMSNH)  
**Repositorio:** https://github.com/1913134h-arch/sistema-estudio-fotografico-bd2.git  

## Tablas y Relaciones
- **usuarios** (`id_usuario` PK): personal del estudio (`ADMIN`, `ASISTENTE`) y autenticación.
- **clientes** (`id_cliente` PK): datos de contacto y notas del cliente.
- **paquetes** (`id_paquete` PK): catálogo de paquetes fotográficos/video, duración, fotos digitales y precio base.
- **servicios_extra** (`id_extra` PK): adicionales cotizables (impresiones, horas extra, álbumes, etc.).
- **reservas** (`id_reserva` PK, `id_cliente` FK, `id_paquete` FK, `id_usuario_fotografo` FK): agenda de sesiones, fecha, hora, locación, total, saldo pendiente, estado de pago y estado de producción.
- **reserva_extras** (`id_reserva` PK/FK, `id_extra` PK/FK): relación muchos a muchos entre reservas y servicios extra con cantidad y subtotal.
- **pagos** (`id_pago` PK, `id_reserva` FK, `id_usuario_registro` FK): anticipos, abonos y liquidaciones asociadas a una reserva.
