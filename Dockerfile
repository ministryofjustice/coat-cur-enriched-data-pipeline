FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.62.0@sha256:e69faf566b8717a64e87f38747659dc372f19a8531f704bf49f414ca8573b3d4

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
