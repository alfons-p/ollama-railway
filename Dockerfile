FROM ollama/ollama

# Write the ed25519 key from env var to enable ollama.com cloud auth
# This must happen before the entrypoint starts ollama serve
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]