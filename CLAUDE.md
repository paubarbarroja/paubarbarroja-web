# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Portfolio personal (`paubarbarroja.com`): un único `index.html` autocontenido (CSS y JS inline, sin build ni dependencias) + `favicon.svg` + `cv.pdf`, servido por nginx. Ver `../CLAUDE.md` para la red compartida.

## Comandos

```bash
cp .env.example .env              # TUNNEL_TOKEN del túnel de Cloudflare
docker compose up -d --build      # requiere la red externa cf-edge
```

Para previsualizar sin Docker basta abrir `index.html` en el navegador. No hay tests ni build.

## Puntos clave

- Este compose define el **único `cloudflared` de todo el server** (`paubarbarroja-tunnel`). Tumbarlo o romperlo deja sin acceso público a todos los proyectos (`reptrack`, `shrtn-dashboard`…); por eso se levanta primero. Las reglas hostname → contenedor están en Cloudflare Zero Trust, no aquí.
- `cloudflared` tiene la versión fijada y no depende de la web (si esta cae, el resto de hostnames sigue funcionando). `TUNNEL_TOKEN` es obligatoria. Actualiza la versión a mano.
- Las cabeceras de seguridad (CSP incluida) están en `security-headers.inc` y se incluyen en cada `location`, porque un `add_header` dentro de un `location` anula los del `server`. Si `index.html` empieza a cargar recursos de otro dominio, añádelo a `$csp` en `nginx.conf`.
- El `Dockerfile` copia ficheros uno a uno (con `--chmod=644`): cualquier asset nuevo (imágenes, otro PDF, un build WebGL de `../pixel-runner`…) necesita su propia línea `COPY` o no se publicará.
- `nginx.conf`: `index.html` y `cv.pdf` con `no-cache` (los cambios se ven al momento), `favicon.svg` cacheado 7 días como `immutable`, y `cv.pdf` se sirve como descarga (`Content-Disposition: attachment`).
- El contenido (experiencia, proyectos) se mantiene sincronizado con el CV: si cambias uno, revisa el otro.
