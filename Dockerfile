FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.65.0@sha256:fadb607cca65243b7cf0036a527aeac0419f75d5ed00262283d209675454002b

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
