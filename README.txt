PROYECTO RULETA DE SORTEOS - NEXT.JS

1) Crear proyecto en Supabase.
2) Abrir SQL Editor y ejecutar el contenido de supabase.sql.
3) En Project Settings > API copiar Project URL, anon/public key y service_role key.
4) Crear .env.local copiando .env.example y completar:
   NEXT_PUBLIC_SUPABASE_URL
   NEXT_PUBLIC_SUPABASE_ANON_KEY
   SUPABASE_SERVICE_ROLE_KEY (solo servidor; nunca publicar esta clave)
   ADMIN_PASSWORD (clave privada larga)
5) Instalar Node.js. En esta carpeta ejecutar:
   npm install
   npm run dev
6) Para publicar: subir la carpeta a un repositorio privado de GitHub.
   En Vercel: Add New > Project > Import Git Repository.
7) En Vercel > Settings > Environment Variables cargar las cuatro variables.
   Incluir SUPABASE_SERVICE_ROLE_KEY y ADMIN_PASSWORD como variables server-side.
   Luego Deploy.

PAGINAS:
- / : formulario público de inscripción.
- /admin : panel privado (usar ADMIN_PASSWORD).
- El alias de cada participante es privado; solo lo ve el administrador.
- Alias de contacto mostrado en la página: solcibeauty.

IMPORTANTE:
Este proyecto es una base inicial. Antes de anunciar el sorteo, completar la configuración
de Supabase y probar altas, acceso de administrador y sorteo. Agregar protección contra
spam/rate limits y definir reglas/condiciones del sorteo. La lista pública solo muestra
el contador; no expone alias ni datos personales.
