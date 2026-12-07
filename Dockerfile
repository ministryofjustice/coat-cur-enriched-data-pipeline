FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.64.0@sha256:f3215c7687535a6c8a07f92d424206a0731140f9a86dac5544e1b964ca16e62e

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
