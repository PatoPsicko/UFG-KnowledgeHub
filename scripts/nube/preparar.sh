#!/usr/bin/env bash
# Deja el backend listo en la nube (o en cualquier Linux): crea .venv, instala
# las dependencias y copia .env.example como .env si no existe.
# Se puede repetir sin problema.   Uso: bash scripts/nube/preparar.sh
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/../.."

[[ -x .venv/bin/python ]] || python3 -m venv .venv
.venv/bin/python -m pip install --quiet --disable-pip-version-check -r requirements.txt
[[ -f .env ]] || cp .env.example .env

echo 'Listo. Pruebas: .venv/bin/python -m pytest   Servidor: .venv/bin/python wsgi.py'
