# EasyCeph

**Cephalometric landmark detection on lateral skull radiographs**  
Institute of Business Administration, Karachi · Undergraduate final-year project · 2021–2022

EasyCeph estimates 19 anatomical landmarks on a lateral skull X-ray. The practitioner can move a misplaced point and see the measurements update before generating a report. Our team built the interface in Flutter and explored two approaches to coordinate regression, a Keras baseline and a PyTorch ResNet-50.

**[Full academic report · 65 pages](docs/EasyCeph-Final-Report-2022.pdf)** · [Abridged report · 5 pages](docs/EasyCeph-Abridged-Report-2022.pdf)

The full-length edition preserves the original May 2022 pagination, team allocation (p. 5), system design (pp. 33–51), experiments and results (pp. 52–61). It removes student IDs, a signature, private links, selected screenshot details and restricted images. The abridged edition includes the contribution matrix, selected passages and the complete 80-epoch results table.

[Results](docs/methodology.md) · [Team contributions](CONTRIBUTIONS.md) · [Original development history](HISTORY.md)

![Image preparation, residual regression, coordinate rescaling and practitioner review](docs/architecture.svg)

## What to explore

| Question | Source |
| --- | --- |
| How does a residual network predict points? | [ResNet-50 with a 38-output linear head](model/resnet50.py) |
| How are predictions mapped to the original image? | [Inference adapter](model/inference.py) and [local Flask API](backend/app.py) |
| What changes when a point moves? | [Flutter review screen](frontend/lib/screens/ceph_analysis.dart) and [measurement geometry](frontend/lib/services/ceph_procedures.dart) |
| How was localization evaluated? | [Metric implementation](evaluation/metrics.py) and [all 19 landmark results](docs/results/epoch80.csv) |

## Results from the 2022 report

The team used the senior clinician's annotations from the 400-image ISBI 2015 benchmark. For the reported 80-epoch run, averaging the 19 landmark errors on the final 100 test images gives **10.93 mm**. On that split, the mean error ranged from 5.26 mm for Porion to 17.39 mm for Soft Tissue Pogonion. These errors make practitioner review essential. This academic prototype has no established clinical validation.

The [experiment notes](docs/methodology.md) distinguish the report's results from later checks of the saved predictions. The original training notebook and the weights for the reported run are unavailable here.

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

## Project origins

Our team developed EasyCeph in 2021–2022 at the Institute of Business Administration, Karachi. This edition brings together two original repositories. Both are private and the links below require access.

| Original repository | Source available in this edition |
| --- | --- |
| [Nabeel110/Easy-Ceph](https://github.com/Nabeel110/Easy-Ceph) | [Flutter and Keras](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-application) · [PyTorch branch](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-pytorch) |
| [muhammad-jawad-92/easy_ceph_evaluations](https://github.com/muhammad-jawad-92/easy_ceph_evaluations) | [Evaluation history](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-evaluation) |

## Scope of this edition

The archived branches preserve the development timeline. This edition adds a portable evaluator, tests and a consistent coordinate format. The [Flutter source](frontend/) documents the original workflow. It needs separate configuration and assets to run. No hosted service, clinical images, Firebase project, historical patient records or trained weights are distributed.

**Team** · Nabeel Ahmed, Humza Ahmed and Muhammad Jawad  
**Supervisor** · Dr. Tahir Syed

Software is provided under the [MIT license](LICENSE). The academic report is credited to its authors. Dataset access and third-party assets are outside this software license.
