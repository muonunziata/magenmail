# Instalar MAGEN Mail 1.0.0 (correo profesional con DKIM propio)
Se instala en **los dos sitios** (magenfold.com y el del hub). No usa servicios externos.
1. Actualiza MAGEN Portal (1.5.5) y MAGEN Hub (1.4.5), y sube `magen-mail.zip` en Plugins → Añadir nuevo → Subir → Activar. Al activarse crea su clave DKIM.
2. Menú **MAGEN Mail → Ajustes y prueba**: el remitente ya es Magen Fold <info@magenfold.com>. Elige **Servidor del sitio** o **SMTP** con el buzón info@ (servidor, puerto 465 SSL, usuario y contraseña del panel de correo de GoDaddy). Guarda.
3. **MAGEN Mail → DNS y DKIM**: copia el registro TXT (Nombre `magen._domainkey` en magenfold.com; en el hub sale otro nombre, p. ej. `magenhub._domainkey`) y pégalo en GoDaddy → Mis productos → DNS → Agregar nuevo registro → TXT. Haz lo mismo con el registro del hub: van los dos en el DNS de magenfold.com.
4. Espera unos minutos y pulsa **Verificar ahora** hasta que diga «Publicado».
5. SPF: en la misma pantalla verás si hay que añadir la IP del servidor del hub (`ip4:…`) al registro SPF que ya tienes. No crees un segundo SPF: edita el que hay. DMARC: el tuyo (quarantine) está bien; con DKIM publicado los correos de MAGEN Mail pasan.
6. Envía una prueba (a tu Gmail y a mail-tester.com). En Gmail, «Mostrar original» debe decir **SPF: PASS, DKIM: PASS, DMARC: PASS**, y ya no aparece «vía secureserver.net».
7. **MAGEN Mail → Registro de envíos** muestra cada correo enviado y, si alguno falla, el error.

## Requisitos
- PHP 7.4 o superior con las extensiones OpenSSL (para crear la clave DKIM) y sodium (para cifrar la clave privada y la contraseña SMTP).
- Para la plantilla con el texto del pie en el idioma del cliente, MAGEN Portal 1.3.0 o superior (opcional).

## Con MAGEN Portal y MAGEN Hub
Desde MAGEN Portal 1.5.5 y MAGEN Hub 1.4.5, si MAGEN Mail está activo los dos plugins le ceden el correo: la pantalla Ajustes → Correo MAGEN desaparece y MAGEN Mail toma los ajustes que hubiera guardados allí. Sin MAGEN Mail, esa pantalla sigue funcionando como respaldo.

## Si algo falla
- **Mail → Registro de envíos** muestra el error de cada correo fallido (por ejemplo «SMTP Error: Could not authenticate» si la contraseña del buzón no es la correcta).
- Si «Verificar ahora» dice «No se pudo consultar», el servidor no puede preguntar al DNS: compruébalo desde fuera con mail-tester.com o con «Mostrar original» en Gmail.
- Para generar una clave nueva (por ejemplo si se cambió de dominio), usa **Regenerar clave** en DNS y DKIM y publica el TXT nuevo; el viejo se puede borrar después.
