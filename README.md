# fastfold-models-mol-1

Mol-1 image. Weights stay on the host and are mounted at `/weights`.

Expected layout:

```text
/weights/checkpoint/mol-1-base.pt
```

```bash
docker build -t fastfold/mol-1:latest .
docker run --gpus all --rm \
  -v /home/juliocesar/DataX/smokes/mol1-data:/weights \
  -v /tmp/mol1-out:/out \
  -e MOL_ROOT_DIR=/weights \
  fastfold/mol-1:latest \
  mol pred -i /opt/Mol-1/examples/examples_with_template/example_9fm7.json \
    -o /out --sample 1 --use_msa false --use_template false
```
