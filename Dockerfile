FROM nvidia/cuda:12.6.3-base-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    PATH="/opt/venv/bin:$PATH" \
    MOL_ROOT_DIR=/weights \
    LAYERNORM_TYPE=torch

# Checkpoint and reference data are mounted at /weights (MOL_ROOT_DIR).
# LAYERNORM_TYPE=torch avoids compiling the CUDA LayerNorm extension, which
# needs nvcc that the CUDA base image does not ship.
RUN apt-get update && apt-get install -y --no-install-recommends \
        python3 python3-pip python3-venv python3-dev ca-certificates git gcc g++ \
    && rm -rf /var/lib/apt/lists/* \
    && python3 -m venv /opt/venv \
    && pip install --upgrade pip \
    && git clone --depth 1 https://github.com/molence/Mol-1.git /opt/Mol-1 \
    && pip install --no-cache-dir -e "/opt/Mol-1[cuda12]"

WORKDIR /opt/Mol-1
CMD ["/bin/bash"]
