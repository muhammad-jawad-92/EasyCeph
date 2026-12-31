"""Local, CPU-only adapter for trusted EasyCeph state dictionaries."""
import math


def to_pixels(values, width, height):
    if len(values) != 38 or min(width, height) <= 0 or not all(map(math.isfinite, values)):
        raise ValueError("Expected 19 finite coordinate pairs and positive dimensions")
    return [round(value * (width if i % 2 == 0 else height) / 100)
            for i, value in enumerate(values)]


def load_predictor(path):
    import numpy as np
    import torch
    from PIL import Image
    from .resnet50 import ResNet50

    model = ResNet50()
    model.load_state_dict(torch.load(path, map_location="cpu", weights_only=True))
    model.eval()

    @torch.inference_mode()
    def predict(image):
        rgb = image.convert("RGB").resize((100, 100), Image.Resampling.BILINEAR)
        pixels = np.asarray(rgb, dtype=np.float32) / 255
        normalized = (pixels - np.array([.485, .456, .406], dtype=np.float32)) / np.array(
            [.229, .224, .225], dtype=np.float32)
        tensor = torch.from_numpy(normalized).permute(2, 0, 1).unsqueeze(0)
        return model(tensor)[0].tolist()

    return predict
