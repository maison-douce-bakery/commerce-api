# ECR Public mirror of the Docker official image (3.13.18-slim), pinned by digest.
FROM public.ecr.aws/docker/library/python:3.15.2-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY db/ db/
COPY simulate_operations.py run.py ./

RUN useradd --system --uid 10001 --no-create-home app
USER 10001

CMD ["python", "run.py"]
