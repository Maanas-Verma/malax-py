from fastapi import FastAPI
from mlx_engine import generate
from huggingface_hub import list_models

app = FastAPI()


@app.get("/health")
def health():
    return {"status": "ok"}


@app.get("/models")
def get_models():
    models = list_models(author="mlx-community")
    return {"models": [model.modelId for model in models]}


@app.post("/generate")
def gen(prompt: str):
    return {"response": generate(prompt)}
