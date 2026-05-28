# Taller Abdul con Supabase y Vercel

Esta versión guarda datos reales en Supabase mediante funciones serverless de Vercel.
El navegador llama a `/api/leads`, `/api/content` y `/api/status`; las claves privadas se usan solo en backend.

## 1. Crear tablas en Supabase

En Supabase abre `SQL Editor`, pega el contenido de `supabase-schema.sql` y ejecútalo.

Se crean:

- `leads`: reservas y presupuestos.
- `site_content`: contenido publicado desde el editor web.
- `vehicle_statuses`: estado de vehículos por matrícula.

## 2. Variables de entorno en Vercel

En Vercel ve a `Project Settings` > `Environment Variables` y añade:

```txt
SUPABASE_URL=https://tu-proyecto.supabase.co
SUPABASE_SECRET_KEY=tu_secret_key_de_supabase
ADMIN_PASSWORD=tu_contraseña_admin
BUSINESS_EMAIL=contacto@tallerabdulzaragoza.com
BUSINESS_WHATSAPP=34976000000
```

Notas:

- `SUPABASE_URL` puede ser la URL base del proyecto o la URL REST completa acabada en `/rest/v1`.
- No pongas `SUPABASE_SECRET_KEY` en `index.html`.
- `SUPABASE_SECRET_KEY` o la legacy `SUPABASE_SERVICE_ROLE_KEY` deben vivir solo en Vercel.
- `ADMIN_PASSWORD` es la clave que pide el editor al publicar contenido.

Después de añadir variables, haz `Redeploy` en Vercel.

## 3. Probar

1. Abre la web en Vercel.
2. Rellena una reserva.
3. Rellena un presupuesto.
4. En Supabase abre `Table Editor` > `leads` y verifica que aparezcan los registros.
5. Para probar estado del vehículo, consulta la matrícula demo `1234 ABC`.

## 4. Añadir estados reales

En Supabase, tabla `vehicle_statuses`, añade una fila:

```txt
plate: 1234 ABC
status: En curso
progress: 62
message: Diagnosis completada...
steps: ["Recepcion", "Diagnosis", "Presupuesto", "Reparacion", "Entrega"]
```

La web mostrará el último estado guardado para esa matrícula.

## 5. Seguridad

Si una secret key se comparte por chat o se sube por error a GitHub, rótala en Supabase antes de producción y actualiza la variable en Vercel.
