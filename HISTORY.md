# Development history

The application began in October 2021. A second Git repository followed in April 2022 for evaluation. Both histories end on 24 May 2022. The team submitted the final report that month.

| Source line | Original tip | Curated source |
| --- | --- | --- |
| Team application and Keras baseline | `13fdc72` | [archive/2022-application](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-application) |
| Jawad's PyTorch branch | `e3f8513` | [archive/2022-pytorch](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-pytorch) |
| Independent evaluation repository | `5f2137a` | [archive/2022-evaluation](https://github.com/muhammad-jawad-92/EasyCeph/tree/archive/2022-evaluation) |

The PyTorch branch split at `2fdc34b`. Its single subsequent commit was never merged into the original application. The team main branch continued for 61 commits. The PyTorch server returned nested coordinate pairs while the Flutter client expected a flat array. The Keras baseline used 64 × 64 inputs and a fixed multiplier of 1935. This edition adapts the PyTorch service to the client. The historical branches retain the original behaviour.

## What changed for publication

The [mapping](docs/commit-map.tsv) pairs 176 application commits and four independent evaluation commits with their curated counterparts. A source allowlist retains Python and Dart code, the Flutter manifest and the original license where present. Some historical commits have no remaining file changes. Project settings, original media, weights, serialized records and machine-specific environments stay private. Contact details and remote references were removed or replaced. These branches are evidence of development, not runnable deployment packages.

Parent relationships, author names, committer names, timestamps and time zones were retained. Private email addresses were replaced with GitHub no-reply addresses. The initial application commit retains its original hash. Rewritten descendants have new hashes and cannot carry the original signatures. Original source repositories are private.

The default branch joins the three lines of work in a contemporary curation commit. Its date records publication preparation. The full-length report retains the original page numbering and academic text with privacy redactions and an updated DOI link in reference 11. The abridged report, diagram, API adapter, client adjustments, synthetic fixtures, portable metrics and Python tests are later work.
