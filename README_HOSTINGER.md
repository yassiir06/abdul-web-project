# Web Taller Abdul

## Opcion recomendada: Vercel + Supabase

Para la version desplegada en Vercel, usa:

- `index.html`
- carpeta `api`
- `supabase-schema.sql`
- `README_SUPABASE_VERCEL.md`

Las reservas, presupuestos, contenido editable y estados de vehiculo se guardan en Supabase.

## Opcion alternativa: Hostinger con PHP

La version antigua para `public_html` usa:

- `index.html`
- `send.php`
- `content.php`
- `status.php`
- carpeta `private`

Antes de publicar, abre `send.php` y cambia:

```php
$recipientEmail = 'contacto@tallerabdulzaragoza.com';
$fromEmail = 'no-reply@tallerabdulzaragoza.com';
$businessWhatsapp = '34976000000';
```

Abre también `content.php` y cambia:

```php
$adminPassword = 'cambia-esta-clave';
```

Uso en Hostinger:

- Reservas y presupuestos validan los campos y envían los datos a `send.php`.
- Estado del vehículo consulta `status.php`; cambia ese archivo para conectarlo a tu base de datos o API del taller.
- Si el email del hosting no está activo todavía, la web muestra WhatsApp y email preparados con el resumen.
- El menú incluye “Editar contenido”. “Guardar aquí” cambia solo tu navegador. “Publicar cambios” guarda en `content.json` usando la contraseña admin.
- `private/leads.csv` guarda una copia de seguridad de leads si el servidor permite escritura.

Prueba rápida tras subir:

1. Abre tu dominio.
2. Rellena una reserva de prueba.
3. Comprueba que llega email o que aparece el resumen con WhatsApp.
4. Entra en menú > Editar contenido, cambia un texto, escribe la contraseña y pulsa “Publicar cambios”.
