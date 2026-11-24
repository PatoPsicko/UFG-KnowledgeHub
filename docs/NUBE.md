# Trabajar en la nube (desde el celular)

Claude Code puede trabajar en una máquina en la nube que clona este repositorio de GitHub. No necesita que tu PC esté encendida.

## Configurarlo una vez

1. En <https://claude.ai/code> conecta tu cuenta de GitHub.
2. Crea un entorno:
   - **Acceso a la red:** *Limited* con **Allow package managers** (el valor por defecto).
   - **Setup script:** pega [`scripts/nube/instalar.sh`](../scripts/nube/instalar.sh) si vas a tocar la app de `mobile/`. Para la web y el backend déjalo vacío.
   - **Variables de entorno:** ninguna. Quien usa el entorno las puede leer, así que no pegues claves ni tu `.env`.
3. Abre una sesión con el repositorio `PatoPsicko/UFG-KnowledgeHub` y elige la rama de trabajo. `main` va atrasada.

Desde el celular: pestaña **Code** de la app de Claude, mismo entorno y misma rama.

## Al empezar cada sesión

```bash
bash scripts/nube/preparar.sh
.venv/bin/python -m pytest
```

Las pruebas no usan red ni claves. Para ver el asistente sin gastar cuota, pon `AI_SIMULATED=1` en `.env`.

Si tocas `mobile/`: `cd mobile && flutter pub get && flutter test`.

## Usar la IA de verdad (opcional)

Permite `api.groq.com` en el entorno y guarda la clave como *network secret* (encabezado `Authorization`, prefijo `Bearer`), no como variable. El router se salta un proveedor sin clave, así que `.env` necesitaría un valor de relleno en `GROQ_API_KEY`. No está comprobado que el secreto lo reemplace.

## Qué no hay en la nube

- Tu base de datos (`instance/`), los archivos subidos (`uploads/`) y tu `.env`.
- Antivirus: el vigilante trabaja sin Defender ni ClamAV.
- Android SDK: el APK se compila en la PC.
- El link para los 20 usuarios: se saca desde la PC con `iniciar.bat`.
- Lo que no esté en GitHub: haz push antes de cambiar de máquina.

## Tiempo de instalación

Flutter pesa 1.5 GB. Si el setup script pasa de unos 5 minutos, la nube no lo guarda en caché y lo repite en cada sesión. En la PC tardó 23 minutos, casi todo en la descarga; en la nube falta medirlo.

Los scripts se probaron en un contenedor Ubuntu 24.04; el entorno de Claude en la nube todavía no.
