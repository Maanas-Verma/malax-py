from mlx_lm import load, generate as mlx_generate

model = None
tokenizer = None

def load_model():
    global model, tokenizer
    if model is not None: return
    # Loading might verify download or cache
    print("Loading model...")
    model, tokenizer = load("mlx-community/parakeet-tdt-0.6b-v2")
    print("Model loaded.")

def generate(prompt: str) -> str:
    if model is None:
        load_model()
    return mlx_generate(model, tokenizer, prompt, max_tokens=200)
