FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.66.0@sha256:217f5c87ba4537e67ea992b62ec2e77b32fc31cc0eb2bf71c769dc8c0a4a1dcc

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
