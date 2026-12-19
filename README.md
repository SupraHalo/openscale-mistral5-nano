# OpenScale Serverless image: Mistral 5 Nano Uncensored

OpenScale Serverless image for `OpenUncensored/NemoChonk-Nano-95B-A7B-Uncensored` on one RTX PRO 6000 96 GB.

- Image: `ghcr.io/suprahalo/openscale-mistral5-nano:latest`
- Suggested OpenScale model id: `local/nemochonk-nano-95b-a7b-uncensored`
- GPU: RTX PRO 6000 96 GB
- Base image: `ghcr.io/sybil-solutions/vllm-nemochonk-sm12x@sha256:791b432143fa60a6ce6deb92677fa6b2bc3b91a5d2b02446b0c83def66b2fb60` (tested SM120 NemoChonk vLLM build)
- Weights: official-format MXFP4/MXFP8 checkpoint with the OpenUncensored refusal ablation, 63.3 GB
- Context: 1,048,576 tokens, MTP depth 2, vision, reasoning and tool parsers enabled

The OpenScale `/opt/serving/boot.sh`, `adapter.py` contract is copied from
`us-docker.pkg.dev/openscale-prod-e73caa/serverless-templates/contract:v1`.
