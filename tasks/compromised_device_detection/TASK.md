# Task: find the compromised devices

**Time: 60–90 minutes.** Use any language/libraries you like (Python + pandas/sklearn/lightgbm is fine, internet access for documentation is OK).

## Scenario

We monitor the traffic of one company network. For every device we know a few anonymized tabular
statistics and **who talked to whom**. A small part of the devices was investigated by analysts and labelled:

| label | meaning |
|---|---|
| 0 | workstation (clean) |
| 1 | P2P bot (infected workstation) |
| 2 | scanner |
| 3 | C2 relay (command & control proxy) |
| 4 | server (clean) |

Your job: predict the label of all the devices that were **not** investigated.

## Files

| file | content |
|---|---|
| `nodes.csv` | one row per device: `id`, anonymised features `f0`..`f11` (some values are missing) |
| `edges.csv` | directed communication graph: `src`, `dst`, `flows` (number of connections), `bytes` (total bytes) |
| `train_labels.csv` | `id,label` for ~40% of the devices |
| `test_ids.csv` | the devices you have to predict (they are part of the graph, only their labels are hidden) |

Feature names are intentionally meaningless, device ids are random.

## Deliverables

1. `predictions.csv` with columns `id,label` – one row for **every** id in `test_ids.csv`.
2. Your code.
3. Be ready to talk for ~10 minutes about: what you tried, what worked, how you validated, how would you compare your result with some kind of baseline, what you would do with more time.

## Evaluation

Primary metric: **balanced accuracy** on the hidden labels of `test_ids.csv` (macro F1 and the confusion matrix are looked at too).

## Notes

* The classes are very imbalanced.
* You may use anything in the files above, including the labels in `train_labels.csv` – the way you do it is part of the task.
* There is no leaderboard, but please decide for yourself how you trust your validation score.