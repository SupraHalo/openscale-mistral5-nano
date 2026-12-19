FROM ghcr.io/sybil-solutions/vllm-nemochonk-sm12x@sha256:791b432143fa60a6ce6deb92677fa6b2bc3b91a5d2b02446b0c83def66b2fb60

COPY --from=us-docker.pkg.dev/openscale-prod-e73caa/serverless-templates/contract:v1 /opt/serving /opt/serving

ENV LM_ENGINE=vllm \
    LM_MODEL=OpenUncensored/NemoChonk-Nano-95B-A7B-Uncensored \
    LM_ARGS="--tokenizer-mode mistral --config-format mistral --load-format mistral --speculative-config {\"method\":\"mtp\",\"num_speculative_tokens\":2,\"draft_lm_head_quantization\":\"nvfp4\",\"use_local_argmax_reduction\":true} --reasoning-parser mistral --tool-call-parser mistral --enable-auto-tool-choice --max-model-len 1048576 --gpu-memory-utilization 0.89 --max-num-seqs 8 --enable-prefix-caching --safetensors-load-strategy eager" \
    VLLM_MISTRAL_ROUTED_MOE_OVERLAP=1 \
    VLLM_MISTRAL_GDP_ONLINE_MXFP8=0 \
    CUDA_DEVICE_ORDER=PCI_BUS_ID

ENTRYPOINT ["bash", "/opt/serving/boot.sh"]
