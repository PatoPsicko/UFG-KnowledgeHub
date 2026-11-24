# UFG Knowledge Hub

Flask + SQLite, frontend sin compilación y app Flutter en `mobile/`. Estructura y comandos: `README.md`. Documentación: `docs/`.

## Reglas

- Se mantiene Flask + SQLite, sin editores de base de datos externos. Los cambios de esquema van en `hub/schema.py`.
- Sin Node. Todo gratis y ligero para la PC.
- Colores y logo de la UFG (azul y naranja). Diseño moderno, sin "estilo IA".
- Nunca subas `.env`, `instance/` ni `uploads/`, ni muestres claves.
- Antes de un commit, las pruebas en verde: `python -m pytest`.
- No hagas push ni merge a `main` sin que lo pidan.

## En la nube

Si la carpeta no tiene `.venv`, corre `bash scripts/nube/preparar.sh`. Detalle en `docs/NUBE.md`.
