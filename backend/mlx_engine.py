from mlx_lm import load, generate as mlx_generate

model, tokenizer = load("mlx-community/parakeet-tdt-0.6b-v2")

def generate(prompt: str) -> str:
    return mlx_generate(model, tokenizer, prompt, max_tokens=200)
