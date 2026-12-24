# MAGEN Mail

Plugin propio de Magen Fold para que todos los correos de los sitios salgan limpios y profesionales, **sin depender de servicios externos**.

- Remitente **Magen Fold <info@magenfold.com>**, con Responder a info@.
- Return-Path alineado con el remitente (SPF), Message-ID del dominio y sin cabecera X-Mailer.
- **Firma DKIM propia**: clave RSA de 2048 bits creada al activar el plugin; la privada se guarda cifrada en la base de datos.
- Plantilla con la marca Magen Fold y versión de texto en todos los correos, también en los que genera el sitio (contraseñas, avisos). El nombre del sistema de gestión no aparece en ningún asunto ni texto.
- Envío por el servidor del sitio o por SMTP con el buzón info@ (contraseña cifrada).
- Asistente DNS: registro TXT de DKIM listo para copiar en GoDaddy, comprobación de DKIM, SPF y DMARC, y propuesta de valores.
- Registro de envíos (fecha, destinatario, asunto, resultado y error, nunca el contenido), con borrado automático.

Se instala en los dos sitios de MAGEN System: magenfold.com (Portal + Admin) y el hub operativo.

## Contenido
| Carpeta | Qué hay |
|---|---|
| `magen-mail/` | El plugin. |
| `instalador/magen-mail.zip` | El zip listo para subir en Plugins → Añadir nuevo → Subir (versión 1.0.1). |
| `instalador/old/` | Versiones anteriores del zip. |
| `docs/INSTALAR.md` | Instalación, DNS en GoDaddy y solución de problemas. |
| `herramientas/empaquetar.sh` | Regenera el zip después de un cambio. |
| `capturas/` | Pantallas del plugin y de los correos. |
| `CHANGELOG.md`, `BITACORA.md` | Qué cambió en cada versión y cómo se probó. |

## Reglas
- Sin ofuscar el código: el antivirus del hosting marca los nombres tipo `_0x`.
- Nada de secretos en el repositorio: la clave DKIM privada y la contraseña SMTP viven solo en la base de datos de cada sitio, cifradas.
- Textos visibles en español. Cada cambio sube la versión y lleva su línea en `CHANGELOG.md` y `BITACORA.md`.
- Licencia GPL-2.0-or-later (ver `LICENSE`).

El código nace en [magensystem](https://github.com/muonunziata/magensystem), junto con MAGEN Portal, MAGEN Hub y MAGEN Admin.
