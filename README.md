# HBingo — Hitster Bingo multijugador

Aplicación web estática para GitHub Pages con Supabase Realtime.

## Incluye
- Crear sala como Host y generar código de seis caracteres.
- Unirse como jugador mediante código.
- Tablero 5×5 con las cinco categorías solicitadas.
- Envío de respuestas y aprobación/rechazo manual por el Host.
- Presencia de participantes y marcador básico.
- Comunicación en tiempo real con Supabase Broadcast y Presence.

## 1. Configurar Supabase
1. Abre tu proyecto en Supabase.
2. Entra a **Project Settings → API**.
3. Copia Project URL y la publishable key (o anon key heredada).
4. En `index.html`, reemplaza:
   - `PEGA_AQUI_TU_SUPABASE_URL`
   - `PEGA_AQUI_TU_PUBLISHABLE_O_ANON_KEY`
5. En **Authentication → Sign In / Providers**, habilita **Anonymous Sign-Ins**.
6. En **Project Settings → API → Exposed schemas** no necesitas exponer tablas para esta versión.
7. En **Database → Replication / Publications**, no necesitas habilitar tablas para Broadcast/Presence.

## 2. Probar localmente
Abre `index.html` en un navegador con Internet. Si el navegador bloquea alguna función local, ejecuta un servidor estático:
- VS Code: extensión Live Server → Open with Live Server.
- O Python: `python -m http.server 8000` y visita `http://localhost:8000`.

Prueba en dos navegadores o dispositivos: uno crea la sala y otro se une.

## 3. Publicar en GitHub Pages
1. Crea un repositorio público llamado `HBingo` (o usa tu repositorio actual).
2. Sube `index.html`, `README.md` y `supabase-schema-optional.sql` a la raíz.
3. En GitHub abre **Settings → Pages**.
4. En **Build and deployment**, elige **Deploy from a branch**.
5. Selecciona `main` y `/ (root)`, y guarda.
6. Espera a que termine el despliegue y abre `https://TU_USUARIO.github.io/HBingo/`.
7. Para actualizar, modifica los archivos y haz commit/push a `main`.

## 4. Importante: seguridad y limitaciones de esta versión
Esta es una primera versión funcional para pruebas. Usa canales públicos de Realtime y un código de sala como identificador. Un usuario técnicamente avanzado podría intentar enviar mensajes falsos o hacerse pasar por Host. La aprobación de respuestas es una validación de juego, no una barrera de seguridad del servidor.

Antes de usarla en eventos abiertos o con información sensible, conviene migrar las acciones críticas a funciones de servidor/Edge Functions y canales privados con políticas Realtime Authorization. También se recomienda persistir salas, jugadores y resultados en tablas con políticas RLS estrictas.

## 5. Consideraciones de juego
- El Host debe permanecer conectado durante la partida.
- La música se reproduce desde el dispositivo o servicio elegido por el Host; la app no incluye audio ni pistas musicales.
- En esta versión el tablero del jugador se genera localmente y las decisiones se transmiten en tiempo real. Para partidas con reconexión completa y persistencia, se debe guardar el tablero en la base de datos.
- No se usa ni se reproduce contenido musical protegido.

## 6. Categorías
- Verde: Nombre de la canción / Song name
- Morado: Década / Decade
- Rosado: Año exacto / Exact year
- Amarillo: Nombre del artista / Artist's name
- Azul: Año ± 3 / Year ± 3
