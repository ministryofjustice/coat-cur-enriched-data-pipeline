FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.67.0@sha256:f2897186ff6c452ca14a220cd7b829157f13ad4ed756966c45f9f00ff8673053

ARG MOJAP_IMAGE_VERSION="default"

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
