#!/bin/sh
# Write the ed25519 key from env var to enable ollama.com cloud auth
if [ -n "$OLLAMA_PRIVATE_KEY_B64" ]; then
    mkdir -p /root/.ollama
    echo "$OLLAMA_PRIVATE_KEY_B64" | base64 -d > /root/.ollama/id_ed25519
    chmod 600 /root/.ollama/id_ed25519
fi

# Start ollama serve
exec /bin/ollama serve