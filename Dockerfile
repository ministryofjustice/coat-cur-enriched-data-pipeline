FROM ghcr.io/ministryofjustice/analytical-platform-airflow-python-base:1.68.0@sha256:fc89d59896626b1c8a830d17fe6cf5247bacf51380e857dee5dc4016fc63fdbf

ENV MOJAP_IMAGE_VERSION=${MOJAP_IMAGE_VERSION}

COPY requirements.txt requirements.txt
COPY scripts/ scripts/

RUN <<EOF
pip install --no-cache-dir --requirement requirements.txt
EOF

ENTRYPOINT ["python3", "scripts/main.py"]
