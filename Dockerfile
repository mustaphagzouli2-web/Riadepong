FROM python:3.12-slim
ARG TARGETARCH=amd64
ARG LITESTREAM_VERSION=v0.3.13
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 DATA_DIR=/data
ADD https://github.com/benbjohnson/litestream/releases/download/${LITESTREAM_VERSION}/litestream-${LITESTREAM_VERSION}-linux-${TARGETARCH}.deb /tmp/litestream.deb
RUN dpkg -i /tmp/litestream.deb && rm /tmp/litestream.deb
COPY riad-eponge.zip /tmp/riad-eponge.zip
RUN python -m zipfile -e /tmp/riad-eponge.zip /tmp/unz && mv /tmp/unz/riad-eponge /app && rm -rf /tmp/unz /tmp/riad-eponge.zip
WORKDIR /app
RUN pip install --no-cache-dir -r requirements.txt
RUN useradd -m riad && mkdir -p /data && chown -R riad /data /app && chmod +x start.sh
USER riad
EXPOSE 8000
CMD ["./start.sh"]
