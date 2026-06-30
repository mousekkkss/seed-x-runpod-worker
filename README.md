# Seed-X RunPod Worker

RunPod Serverless image for `ByteDance-Seed/Seed-X-PPO-7B`.

This image extends the official `runpod/worker-v1-vllm:v2.22.4` worker and adds the tokenizer files that are missing from the full BF16 Seed-X model repo. It does not bundle the 15GB model weights. RunPod downloads the model from Hugging Face when the worker starts.

## Docker Image

After the GitHub Action finishes, use:

```text
ghcr.io/mousekkkss/seed-x-runpod-worker:latest
```

If RunPod cannot pull it, open the package page in GitHub and make the container package public, or add GitHub Container Registry credentials in RunPod.

## RunPod Settings

Use a custom Serverless deployment from Docker registry.

Container image:

```text
ghcr.io/mousekkkss/seed-x-runpod-worker:latest
```

Container disk:

```text
80 GB
```

Recommended GPU:

```text
A40 48GB or better
```

You can leave most environment variables empty because the image sets defaults. If you want to override them in RunPod, use:

```env
MODEL_NAME=ByteDance-Seed/Seed-X-PPO-7B
TOKENIZER=/opt/seed-x-tokenizer
TOKENIZER_NAME=/opt/seed-x-tokenizer
TOKENIZER_MODE=hf
CONFIG_FORMAT=hf
LOAD_FORMAT=safetensors
DTYPE=bfloat16
MAX_MODEL_LEN=2048
MAX_NUM_BATCHED_TOKENS=2048
MAX_NUM_SEQS=4
GPU_MEMORY_UTILIZATION=0.9
MAX_CONCURRENCY=1
OPENAI_SERVED_MODEL_NAME_OVERRIDE=seed-x
```

Optional but recommended:

```env
HF_TOKEN=your_huggingface_token
```

## Test Request

Use the normal RunPod request endpoint with this body:

```json
{
  "input": {
    "prompt": "Translate the following Chinese sentence into English:\n一只宇航服的猫站在月球上 <en>",
    "sampling_params": {
      "temperature": 0,
      "max_tokens": 128,
      "skip_special_tokens": true
    }
  }
}
```

Seed-X needs the target language tag at the end of the prompt, such as `<en>`, `<zh>`, `<ja>`, or `<ko>`. It is not a chat model, so use `prompt` instead of `messages`.
