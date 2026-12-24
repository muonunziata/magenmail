# Cambios

## 1.0.1 (14-dic-2026)
- El logo y el nombre de los correos llevan siempre a magenfold.com, también en los que salen del hub.

## 1.0.0 (12-dic-2026)
- **MAGEN Mail 1.0.0**: plugin propio para el correo, sin depender de servicios externos. Se instala en los dos sitios y se encarga de todos los correos (registro, avisos, contraseñas, alertas y los de WordPress):
  - Remitente **Magen Fold <info@magenfold.com>** y Responder a info@.
  - Return-Path (remitente de sobre) = info@, para que el SPF se alinee y Gmail deje de mostrar «vía secureserver.net». Message-ID en magenfold.com, sin cabecera X-Mailer.
  - **Firma DKIM propia**: al activarse crea una clave RSA de 2048 bits (la privada se guarda cifrada) y firma cada correo. La pantalla DNS y DKIM muestra el registro TXT para pegar en GoDaddy, los pasos y un botón «Verificar ahora».
  - Revisa SPF y DMARC y propone valores. Si el servidor no puede consultar el DNS, lo dice en vez de dar «no encontrado».
  - Plantilla de marca y versión de texto en todos los correos, también en los de WordPress (contraseñas, avisos), que antes salían en texto plano. La palabra «WordPress» se cambia por Magen Fold en asuntos y textos, y los avisos de actualización de WordPress no se envían.
  - Envío por el servidor del sitio o por SMTP con el buzón info@ (la contraseña se guarda cifrada).
  - Registro de envíos (fecha, destinatario, asunto, resultado y error, nunca el contenido), con borrado automático a los 90 días, y correo de prueba.
- Portal 1.5.5 y Hub 1.4.5: cuando MAGEN Mail está activo le ceden todo el correo; la pantalla Ajustes → Correo MAGEN desaparece y queda solo como respaldo sin el plugin. Los ajustes guardados allí (SMTP) los toma MAGEN Mail.

