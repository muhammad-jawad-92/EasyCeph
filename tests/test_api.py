import io
import os
import unittest
from PIL import Image
from backend.app import create_app
from model.inference import load_predictor


def post(predict):
    stream = io.BytesIO()
    Image.new("RGB", (320, 200), (120, 120, 120)).save(stream, "PNG")
    stream.seek(0)
    return create_app(predict).test_client().post("/predict", data={"file": (stream, "demo.png")})


class API(unittest.TestCase):
    def test_coordinates(self):
        self.assertEqual(post(lambda _: [50, 25] * 19).get_json(), [160, 50] * 19)

    def test_invalid(self):
        client = create_app(None).test_client()
        self.assertEqual(client.post("/predict").status_code, 400)
        self.assertEqual(client.post("/predict", data={"file": (io.BytesIO(b"bad"), "a.png")}).status_code, 400)

    @unittest.skipUnless(os.getenv('EASYCEPH_WEIGHTS'), 'Requires private weights')
    def test_checkpoint(self):
        response = post(load_predictor(os.environ['EASYCEPH_WEIGHTS']))
        self.assertEqual(response.status_code, 200)
        self.assertEqual(len(response.get_json()), 38)
