# MSCS 634 - Project Deliverable 3
**Shawn Miller | Data Mining**

I used 524,878 cleaned UCI Online Retail records to classify orders, group customers, and identify products bought together.

## Classification
I trained Decision Tree and KNN on the earliest 80% of invoices and tested on the latest 20%. High-value orders exceeded £502.10, the training set's 75th percentile. Grid search with five time-series folds selected a tree depth of 5 and a minimum leaf size of 30. Validation F1 was 0.751. Limiting depth and requiring 30 samples per leaf reduces overly specific splits and helps prevent overfitting. KNN features were scaled so larger numeric ranges did not dominate distance.

| Model | Accuracy | F1 | ROC AUC |
|---|---:|---:|---:|
| Decision Tree | 82.6% | 0.634 | 0.777 |
| Tuned Decision Tree | 89.5% | 0.755 | 0.928 |
| KNN | 87.0% | 0.669 | 0.862 |

The tuned tree performed best across all three test metrics. It could help flag high-value orders once basket details are known.

![Confusion matrices](figures/confusion_matrices.png)
![ROC curves](figures/roc_curves.png)
![Model comparison](figures/model_comparison.png)

## Clustering
K-Means used log-transformed and scaled recency, frequency, and monetary features. Two clusters gave the best sampled silhouette score (0.432), indicating moderate separation.

| Group | Customers | Median days since purchase | Median orders | Median spending (£) |
|---|---:|---:|---:|---:|
| 0: Occasional | 2,672 | 96 | 1 | 363.08 |
| 1: Frequent | 1,666 | 16 | 6 | 2,061.08 |

Occasional customers may benefit from reactivation offers, while frequent customers are good candidates for loyalty rewards. Customers without IDs were excluded.

![Customer clusters](figures/customer_clusters.png)

## Association rules
Apriori used minimum support of 1%, confidence of 20%, and lift above 1.

| Purchased together | Additional product | Support | Confidence | Lift |
|---|---|---:|---:|---:|
| Rosemary and parsley herb markers | Thyme herb marker | 1.02% | 94.4% | 79.52 |

This rule suggests a herb marker bundle or a related-product recommendation. Its low support means the pattern applies to a small share of orders. All ten leading rules are in `association_rules.csv`.

![Association rules](figures/rule_patterns.png)

## Challenges
High-value orders are less common, so I tuned using F1 rather than accuracy alone. Customer spending was skewed, so I used log transforms and scaling. Missing customer IDs were excluded from clustering. To reduce memory use, I filtered rare products before Apriori. Low-support rules are treated as targeted opportunities, not general buying habits.

## Conclusion
The tuned tree, customer groups, and product rules could support order handling, targeted marketing, and inventory planning. These ideas need testing on future purchases before business use.

## Run
Install dependencies with `python -m pip install -r requirements.txt`, then run the notebook in order. The cleaned dataset, figures, and result CSVs are included.

## Reference
Chen, D. (2015). *Online Retail*. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33
