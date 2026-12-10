# PesaPap Growth Analytics

## Project Overview

This project analyzes PesaPap fintech user activity, transaction performance, customer segments, cohort retention and an A/B experiment using Python, SQL and SQLite.

The objective is to identify growth opportunities, understand customer behaviour and evaluate whether a simplified signup screen improves user conversion.

## Dataset Descriptions

### 1. users.csv
Contains registered user information.

- `user_id`: Primary Key (PK)
- `signup_date`: User registration date
- `county`: User's county
- `acquisition_channel`: Channel through which the user was acquired

### 2. transactions.csv
Contains user transaction records.

- `txn_id`: Primary Key (PK)
- `user_id`: Foreign Key (FK) referencing `users.user_id`
- `txn_date`: Transaction date
- `product`: Financial product used
- `amount`: Transaction amount in KES

### 3. experiment.csv
Contains A/B experiment assignments and conversion outcomes.

- `user_id`: Primary Key (PK) and Foreign Key (FK) referencing `users.user_id`
- `group`: Experiment group (A or B)
- `converted`: Conversion outcome (0 or 1)

## Tools and Technologies

- Python
- pandas
- NumPy
- SciPy
- SQLite
- SQL
- Jupyter Notebook

## Project Structure

```text
plp-da-a7-pesapap-growth-analytics/
│
├── generate_data.py
├── users.csv
├── transactions.csv
├── experiment.csv
├── pesapap_analysis.ipynb
├── README.md
├── requirements.txt
├── .gitignore
│
├── sql/
│   └── queries.sql
│
└── reports/
    └── growth_memo.md
```

## How to Run the Project

1. Clone or download this repository.
2. Install the required libraries:

   `pip install -r requirements.txt`

3. Generate the datasets:

   `python generate_data.py`

4. Open Jupyter Notebook:

   `python -m notebook`

5. Open `pesapap_analysis.ipynb` and run the cells in order.

The notebook creates the SQLite database and executes the SQL queries, KPI analysis, RFM segmentation, cohort retention and A/B experiment analysis.

## Key Findings

- 3,000 registered users were analyzed.
- 8,263 valid transactions were identified after data validation.
- Valid transaction value was KES 10,956,780.
- Send Money recorded the highest raw transaction value among the four products.
- RFM analysis identified 814 Champions and 814 At Risk users.
- Group B achieved a 13.81% conversion rate compared with 10.46% for Group A.
- The experiment recorded a statistically significant improvement (p = 0.005168).

## Headline Recommendation

PesaPap should consider adopting the simplified signup screen because it achieved a statistically significant 31.96% relative conversion lift. The business should also strengthen customer retention and address the transaction date inconsistencies identified during data validation.

## Data Quality Note

A total of 3,737 transactions were dated before the corresponding user signup dates. These were excluded from the main KPI and customer segmentation analysis.