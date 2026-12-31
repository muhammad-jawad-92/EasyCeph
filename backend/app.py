"""Loopback research service. Never send patient data."""
import argparse
from flask import Flask, jsonify, request
from PIL import Image
from model.inference import load_predictor, to_pixels


def create_app(predict):
    app = Flask(__name__)
    app.config["MAX_CONTENT_LENGTH"] = 16 * 1024 * 1024

    @app.post("/predict")
    def infer():
        upload = request.files.get("file")
        if not upload:
            return jsonify(error="Missing file"), 400
        try:
            with Image.open(upload.stream, formats=("PNG", "JPEG")) as image:
                if image.width * image.height > 12_000_000:
                    return jsonify(error="Image exceeds 12 megapixels"), 413
                image.load()
                return jsonify(to_pixels(predict(image), *image.size))
        except (OSError, SyntaxError, Image.DecompressionBombError):
            return jsonify(error="Invalid PNG or JPEG"), 400

    return app


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("checkpoint", help="Trusted local ResNet-50 state dictionary")
    create_app(load_predictor(parser.parse_args().checkpoint)).run(host="127.0.0.1", debug=False)
