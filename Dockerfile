FROM runpod/worker-v1-vllm:v2.22.4

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ENV SEED_X_TOKENIZER_DIR=/opt/seed-x-tokenizer

RUN mkdir -p "${SEED_X_TOKENIZER_DIR}"

ADD https://huggingface.co/ByteDance-Seed/Seed-X-PPO-7B/resolve/main/tokenizer.json /opt/seed-x-tokenizer/tokenizer.json
COPY tokenizer/tokenizer_config.json /opt/seed-x-tokenizer/tokenizer_config.json
COPY tokenizer/special_tokens_map.json /opt/seed-x-tokenizer/special_tokens_map.json

RUN python3 -c "from transformers import AutoTokenizer; tok = AutoTokenizer.from_pretrained('/opt/seed-x-tokenizer'); print(type(tok).__name__, len(tok))"

ENV MODEL_NAME=ByteDance-Seed/Seed-X-PPO-7B \
    TOKENIZER=/opt/seed-x-tokenizer \
    TOKENIZER_NAME=/opt/seed-x-tokenizer \
    TOKENIZER_MODE=hf \
    CONFIG_FORMAT=hf \
    LOAD_FORMAT=safetensors \
    DTYPE=bfloat16 \
    MAX_MODEL_LEN=2048 \
    MAX_NUM_BATCHED_TOKENS=2048 \
    MAX_NUM_SEQS=4 \
    GPU_MEMORY_UTILIZATION=0.9 \
    MAX_CONCURRENCY=1 \
    OPENAI_SERVED_MODEL_NAME_OVERRIDE=seed-x \
    RAW_OPENAI_OUTPUT=0

LABEL org.opencontainers.image.title="Seed-X RunPod Worker" \
      org.opencontainers.image.description="RunPod vLLM worker image for ByteDance-Seed/Seed-X-PPO-7B with a patched tokenizer config." \
      org.opencontainers.image.source="https://github.com/mousekkkss/seed-x-runpod-worker"
