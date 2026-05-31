FROM python:3.11-slim
RUN pip install --no-cache-dir litellm[proxy]
EXPOSE 4000
ENTRYPOINT ["litellm"]
