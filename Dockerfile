FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.69.0@sha256:57e620ea8bcbf120dcb6c9ed62d58a918b22996d9b87ecfe10f344725a3214ac

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
