#!/bin/sh
set -e

# Guardar el PID del script
echo $$ > /var/run/script.pid

# Iniciar ollama en segundo plano
ollama serve &
OLLAMA_PID=$!

# espera a que el daemon esté listo
until curl -sf http://localhost:11434/api/tags >/dev/null; do
  sleep 0.5
done

# crea el modelo si no existe
if ! ollama show calendario:natural >/dev/null 2>&1; then
  echo "Creando modelo calendario:natural desde /Modelfile..."
  ollama create calendario:natural -f /Modelfile
fi

# mantener el proceso en foreground
wait $OLLAMA_PID
