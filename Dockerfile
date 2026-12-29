# Kilowatch server: the same image self-hosted and on Fly.io. Python standard library only.
FROM python:3.12-slim

ENV KW_DB=/data/kilowatch.db 
ENV KW_PORT=8080 
ENV PYTHONUNBUFFERED=1
ENV UID=99
ENV GID=100
ENV DATA_PERM=770
ENV USER="kilowatch"
VOLUME /data
EXPOSE $KW_PORT
RUN useradd --create-home --uid $UID --gid $GID $USER && mkdir /data && chown $USER /data
USER kilowatch
ADD --chmod=777 https://raw.githubusercontent.com/zpoon/gen5w-kilowatch/refs/heads/main/server/kilowatch_cloud.py /app/kilowatch_cloud.py

HEALTHCHECK --interval=60s CMD python3 -c "import urllib.request;urllib.request.urlopen('http://127.0.0.1:$KW_PORT/healthz')"
CMD ["python3", "/app/kilowatch_cloud.py"]
