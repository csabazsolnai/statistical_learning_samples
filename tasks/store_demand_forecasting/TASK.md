# Practice task — Store demand forecasting

**Time: 90 minutes.** Set a timer before reading past this line if you want the timed version, no AI coding assistant.

## Data provenance
[FreshRetailNet-50K](https://huggingface.co/datasets/Dingdong-Inc/FreshRetailNet-50K) by Dingdong-Inc, licensed [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Real, anonymised sales of perishable goods. See the [technical report](https://arxiv.org/abs/2505.16319) (read it *after* the task, it discusses approaches).

Run `./download_data.sh` once to fetch the data into `data/`.

## Scenario
You work at a fresh grocery retailer. Goods spoil quickly, so each store needs to know how much of each product it is likely to sell over the coming week.

## Data
One row per store, product and day. 50,000 store-product series.

| file | rows | dates |
|---|---|---|
| `data/train.parquet` | 4,500,000 | 2024-03-28 to 2024-06-25 (90 days) |
| `data/eval.parquet` | 350,000 | 2024-06-26 to 2024-07-02 (7 days) |

| column | meaning |
|---|---|
| `city_id`, `store_id` | encoded location |
| `management_group_id`, `first_category_id`, `second_category_id`, `third_category_id`, `product_id` | encoded product hierarchy |
| `dt` | date, stored as a string |
| `sale_amount` | daily sales quantity, rescaled by an undisclosed coefficient. **This is the target.** |
| `hours_sale` | 24 values, sales per hour |
| `stock_hour6_22_cnt` | number of out-of-stock hours between 6:00 and 22:00 |
| `hours_stock_status` | 24 values, 1 = out of stock in that hour |
| `discount` | price multiplier (1.0 = no discount, 0.9 = 10% off) |
| `holiday_flag` | holiday indicator |
| `activity_flag` | promotional activity indicator |
| `precpt`, `avg_temperature`, `avg_humidity`, `avg_wind_level` | weather |

The two hourly columns are large. Load only what you need:

```python
import pandas as pd

columns = ["store_id", "product_id", "dt", "sale_amount", "stock_hour6_22_cnt"]
df = pd.read_parquet("data/train.parquet", columns=columns)
```

You may work on a subset (for example a few cities or stores) if the full set is too slow. Say how you chose it.

## Task
Standing on the evening of **2024-06-25**, forecast `sale_amount` for every store-product pair for each of the next 7 days.

1. Explore the data. Note anything that affects how you should model or evaluate it.
2. Build a simple baseline first.
3. Build a model that beats it. Decide which columns you can actually use at forecast time, and write down your assumptions.
4. Validate using `train.parquet` only, in a way that reflects how the forecast will be used. Score on `eval.parquet` once, at the end.
5. Decide what to do about out-of-stock periods, in training and in evaluation.
6. Identify what drives the forecast, and where it does worst.
7. The store must order stock. Running out of a unit costs twice as much as throwing one away. How would you turn your forecast into an order quantity?
8. Prepare a short (5-bullet) summary as if presenting to a team: approach, headline result, one limitation, one thing you'd do with more time.

## Evaluation
Report both of these on the 7 evaluation days, over rows with `stock_hour6_22_cnt == 0`:

- **WAPE:** `sum(|forecast - actual|) / sum(actual)`
- **Bias:** `sum(forecast - actual) / sum(actual)`

Be ready to explain what this scoring rule leaves out.

## Constraints
Stick to the time budget if doing the timed version. Stop wherever you are and write the summary with what you have.
