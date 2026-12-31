import unittest
from evaluation.metrics import evaluate
from model.inference import to_pixels


class Core(unittest.TestCase):
    def test_scaling(self):
        self.assertEqual(to_pixels([25, 50] * 19, 640, 480), [160, 240] * 19)

    def test_bad_shape(self):
        with self.assertRaises(ValueError):
            to_pixels([1, 2], 640, 480)

    def test_metrics(self):
        cases = [dict(target=[[0, 0]] * 19, prediction=[[3*i, 4*i]] * 19) for i in (1, 3)]
        result = evaluate(cases)
        self.assertEqual(len(result), 19)
        self.assertAlmostEqual(result[0]['mre_mm'], 1)
        self.assertAlmostEqual(result[0]['sd_mm'], 0.5 ** .5)
