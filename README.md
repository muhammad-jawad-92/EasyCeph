# EasyCeph

**Cephalometric landmark detection on lateral skull radiographs**  
Institute of Business Administration, Karachi · Undergraduate final-year project · 2021–2022

EasyCeph estimates 19 anatomical landmarks on a lateral skull X-ray. In the Flutter interface, a practitioner can drag a misplaced point, see the measurements update and generate a report.

**Muhammad Jawad’s contribution** · As part of a three-person team, Jawad implemented the [PyTorch ResNet-50 and Flask inference API](https://github.com/muhammad-jawad-92/EasyCeph/commit/ed3f95926f7b7d73b7ef6d87e72e32f9c9187cbd). The network predicts 19 pairs of coordinates in one pass. His code maps each pair back to the original image dimensions, and his [evaluation scripts](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-evaluation) measure localization error for each landmark.

**[Full academic report · 65 pages](docs/EasyCeph-Final-Report-2022.pdf)** · [Abridged report · 5 pages](docs/EasyCeph-Abridged-Report-2022.pdf)

The May 2022 report covers [team responsibilities](CONTRIBUTIONS.md) (p. 5), system design (pp. 33–51) and experiments (pp. 52–61). The abridged edition includes the contribution matrix and the complete 80-epoch results table.

![Image preparation, residual regression, coordinate rescaling and practitioner review](docs/architecture.svg)

## What to explore

| Question | Source |
| --- | --- |
| How does a residual network predict points? | [ResNet-50 with a 38-output linear head](model/resnet50.py) |
| How are predictions mapped to the original image? | [Inference adapter](model/inference.py) and [local Flask API](backend/app.py) |
| What changes when a point moves? | [Flutter review screen](frontend/lib/screens/ceph_analysis.dart) and [measurement geometry](frontend/lib/services/ceph_procedures.dart) |
| How was localization evaluated? | [Metric implementation](evaluation/metrics.py) and [all 19 landmark results](docs/results/epoch80.csv) |

## Evaluation

The team evaluated landmark localization on the ISBI 2015 benchmark using a senior clinician’s annotations. Of the 400 radiographs, 150 were used for training, 150 for validation and 100 for final testing. The [experiment notes and results](docs/methodology.md) explain how we measured error in millimetres and distinguish the original report from later analysis of saved predictions.

EasyCeph is an academic prototype and has not been clinically validated.

## Try landmark review offline

Open [review.html](examples/review.html) from a local copy in a browser. Move any of three synthetic points to see the ANB angle change. This standalone illustration was created for the curated edition. It does not access a camera, server or patient data.

<details>
<summary>Preview the synthetic example</summary>

![Synthetic ANB angle demonstration](docs/review.png)

</details>

## Try the evaluation offline

With Python 3.10 or later, run these commands from the repository root. The synthetic example needs only the standard library. No credentials, images or model download are required.

```sh
python3 -m evaluation.metrics examples/synthetic.json
python3 -m unittest tests.test_core -v
```

The example uses two artificial cases with errors of 0.5 and 1.5 mm at each point. Expect a mean of 1.0 mm and a sample standard deviation of about 0.707 mm.

For local API tests, use a virtual environment and install the optional dependencies.

```sh
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r backend/requirements.txt
python -m unittest discover -v
```

The checkpoint test skips unless you set `EASYCEPH_WEIGHTS` to a trusted compatible state dictionary. With such a file, run `python -m backend.app "$EASYCEPH_WEIGHTS"`. The loopback endpoint accepts a multipart PNG or JPEG under `file` at `POST /predict` and returns 38 alternating x and y pixel coordinates. Use synthetic inputs only. Never upload patient data.

## Development history

The [2021–2022 archive](HISTORY.md) preserves the [Flutter application and Keras baseline](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-application), the separate [PyTorch implementation](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-pytorch) and the [evaluation scripts](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-evaluation).

This edition adds a consistent coordinate format for the API and client, a portable evaluator, tests and a synthetic demo. The [Flutter source](frontend/) requires separate configuration and assets. The original training notebook, trained weights and clinical data are unavailable here.

**Team** · Nabeel Ahmed, Humza Ahmed and Muhammad Jawad  
**Supervisor** · Dr. Tahir Syed

Software is provided under the [MIT license](LICENSE). The academic report is credited to its authors. Dataset access and third-party assets are outside this software license.
