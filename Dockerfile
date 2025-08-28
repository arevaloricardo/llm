FROM ollama/ollama:latest

ENV OLLAMA_HOST=0.0.0.0

RUN apt-get update && apt-get install -y curl

COPY Modelfile /Modelfile
COPY docker-init.sh /docker-init.sh
RUN chmod +x /docker-init.sh

EXPOSE 11434

ENTRYPOINT ["/docker-init.sh"]
