FROM runpod/pytorch:2.8.0-py3.11-cuda12.8.1-cudnn-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV PIP_NO_CACHE_DIR=1
ENV UV_LINK_MODE=copy
ENV VLLM_WORKER_MULTIPROC_METHOD=spawn
ENV HF_HOME=/workspace/.cache/huggingface
ENV TRANSFORMERS_CACHE=/workspace/.cache/huggingface

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl wget vim tmux ca-certificates openssh-server \
    && rm -rf /var/lib/apt/lists/*

RUN python -m pip install -U pip setuptools wheel uv

RUN uv pip install --system --link-mode=copy "vllm==0.11.1" --torch-backend=cu128

RUN python -m pip install --no-cache-dir pandas pyarrow requests tqdm

WORKDIR /workspace
