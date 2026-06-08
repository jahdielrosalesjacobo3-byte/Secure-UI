# Secure-UI

Fork personalizado de eDEX-UI v2.2.8 con branding **SECURECORP** y tema verde.

## Contenido

- `app-source/` — Código de la interfaz modificada (sin `node_modules`)
- `config/` — `settings.json` y tema `tron` en verde
- `scripts/apply.sh` — Aplica los cambios a una instalación local de eDEX-UI

## Requisitos

- macOS con [eDEX-UI v2.2.8](https://github.com/GitSquared/edex-ui/releases/tag/v2.2.8) instalado en `/Applications/eDEX-UI.app`
- Node.js (para empaquetar `app.asar` con `npx asar`)

## Instalación

```bash
git clone https://github.com/jahdielrosalesjacobo3-byte/Secure-UI.git
cd Secure-UI
./scripts/apply.sh
```

Cierra eDEX-UI (⌘ + Q) antes de ejecutar el script. Luego abre la app:

```bash
open -a "eDEX-UI"
```

## Personalizaciones

- Branding **SECURECORP** (intro, terminal, boot log)
- Color global verde neón (`rgb(0, 255, 90)`)
- Reloj corregido para zona horaria de México
- Terminal en puerto **3001** (evita conflicto con servicios en el 3000)
- Shell **zsh** con directorio de inicio en `$HOME`

## Nota

No renombres el bundle de macOS (`CFBundleName` / `productName`); Electron requiere el nombre interno **eDEX-UI** para arrancar.
