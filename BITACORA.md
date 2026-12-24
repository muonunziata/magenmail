# Bitácora

## 17-dic-2026 · Índice y respaldo
**Qué:** Se añade `INDICE.md` (carpetas, versión vigente, instaladores y ramas pendientes) como parte de la organización de la cuenta de GitHub. Antes se hizo un respaldo completo de este repositorio (todas las ramas, `git bundle` verificado) en Google Drive, carpeta «Respaldo GitHub». Sin cambios en el código.
**Por qué:** muo pidió organizar el GitHub con un índice y una bitácora por proyecto.

## 12-dic-2026 · MAGEN Mail 1.0.0
**Qué:** plugin `magen-mail/`. `class-mm-core.php`: remitente, `wp_mail_from(_name)`, filtro `wp_mail` (asunto sin WordPress, Reply-To), `phpmailer_init` (SMTP; plantilla HTML + AltBody, Sender = From, Hostname del dominio, XMailer vacío, firma). `class-mm-dkim.php`: par RSA 2048 con OpenSSL (privada con `seal`, misma clave que Magen_Security), selector por sitio («magen» en el dominio del remitente, «magen<host>» en otro), firma con `DKIM_private_string`, consultas `dns_get_record` (DKIM/SPF/DMARC; sin NS = «no se pudo consultar») y propuestas de SPF/DMARC. `class-mm-log.php`: tabla `wp_magen_mail_log` y purga diaria. `class-mm-admin.php`: menú MAGEN Mail con Ajustes y prueba, DNS y DKIM, Registro. `Magen_Brand` cede el correo si existe `Magen_Mail` (sender/email_html delegan). Sin servicios externos, por decisión de muo.
**Por qué:** muo (12-dic): el correo de prueba llegaba «vía p3plzcpnl505663.prod.phx3.secureserver.net», no autenticado y a spam; pidió «un plugin que haga ese envío más limpio y profesional», «sin depender de nadie externo», con el correo de info@ y la identidad de Magen.
**Probado:** ~/mgenv con un SMTP falso que guarda el mensaje crudo. Los dos sitios envían como «Magen Fold <info@magenfold.com>», con MAIL FROM info@, sin X-Mailer, en multipart/alternative y con la plantilla. La firma DKIM se verificó con dkimpy contra el TXT publicado: válida en el portal («Password Reset» de WordPress) y en el hub (aviso HTML). Pantallas probadas: prueba enviada, registro con 4 filas, DNS «No se pudo consultar» en el sandbox (su DNS no responde TXT/NS). Sin errores de consola.
**Archivos:** `magen-mail/*`, `magen-portal/includes/class-magen-brand.php`, `magen-hub/includes/class-magen-brand.php`, `magen-portal/includes/class-mp-admin.php`, `magen-portal.php`, `magen-hub.php`, `herramientas/empaquetar.sh`.


## 12-dic-2026 · Repositorio propio
**Qué:** se crea `magenmail` con el plugin, el instalador, la guía, las capturas y su script de empaquetado.
**Por qué:** muo pidió guardar en un repositorio aparte todo lo relacionado con MAGEN Mail.
**Probado:** el zip generado con `herramientas/empaquetar.sh` es idéntico, archivo por archivo, al entregado.

## 24-dic-2026 · MAGEN Mail 1.0.1 en este repositorio
**Qué:** se trae de `magensystem` la versión 1.0.1 (el logo y el nombre de los correos llevan a magenfold.com, también desde el hub). `instalador/magen-mail.zip` pasa a ser la 1.0.1 y la 1.0.0 queda en `instalador/old/`.
**Por qué:** muo pidió tener en los instaladores la última versión de cada plugin; aquí seguía la 1.0.0.
**Probado:** el contenido del zip es idéntico a `magen-mail/` y al zip que se instala desde `magensystem`. No se volvió a probar en WordPress.
**Archivos:** `magen-mail/magen-mail.php`, `magen-mail/includes/class-mm-core.php`, `instalador/`, `CHANGELOG.md`, `README.md`.
