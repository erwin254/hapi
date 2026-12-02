# Publicar el motor en api.fhirchile.cl

Servidor: `fhirchile-api`, imagen `fhirchile-hapi:local`, código en `/srv/fhirchile-hapi`.
Ruta del tráfico: Cloudflare Tunnel (`c94b0f29`) → Caddy (`web-caddy`, `:80`) → `fhirchile-api:8080`.

## Levantar o actualizar

```bash
cd /srv/fhirchile-hapi
sudo docker compose build          # compila el jar con Maven y arma la imagen
sudo docker compose up -d
sudo docker logs fhirchile-api --tail 20
```

`./app` es una copia del repo y `./data` guarda la base H2 (`/data/hapidb`). Al actualizar el
código: reemplazar `./app` y repetir `build` + `up -d`.

## Endpoints públicos

- `GET /health` — estado del servicio
- `GET /fhir/metadata` — CapabilityStatement
- `GET|POST /fhir/Patient`, `GET|PUT|DELETE /fhir/Patient/{id}`
- Igual para `Observation` y `Organization`

La consola H2 (`/h2-console`) queda bloqueada en el proxy: permite administrar la base sin clave.

## Infraestructura que hay que tocar para un hostname nuevo

1. `Caddyfile` en `/srv/web`: bloque `http://api.fhirchile.cl { reverse_proxy fhirchile-api:8080 }`
   y `docker exec web-caddy caddy reload --config /etc/caddy/Caddyfile`.
2. `/etc/cloudflared-rivialab/config.yml`: línea `- hostname: api.fhirchile.cl` con
   `service: http://localhost:80`, luego `systemctl restart cloudflared-rivialab`.
3. DNS en Cloudflare: `CNAME api` → `c94b0f29-949f-40fa-9e50-9a55a835d385.cfargotunnel.com`,
   proxied.

## Pendientes conocidos

- La app Laravel (`erwin254/fhir_chile`) todavía no consume este motor.
- Base H2 en archivo: sin respaldos automáticos ni usuario/clave; `/fhir/**` es público.
- Sin límite de tasa ni WAF en el hostname.
