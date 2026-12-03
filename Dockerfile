FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.63.0@sha256:8e77cc9db69c37d106f75e38267faf2a279eedfd99b5dcde93a8cb7ab76ac7c7

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
