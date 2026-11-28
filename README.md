# AI & Data Science Mastery

A record of learning data work from the operations underneath the libraries.

Assignments 1–5 stay in core Python: load a CSV, clean types, validate rows, group, and look records up with lists, dictionaries, and sets. Assignment 6 practices classes on a bank account. NumPy is finished — two churn notebooks, then a retail sales report. After that the work turned to the math behind scoring and similarity, in a linear-algebra notebook. Current work is Pandas on the Olist e-commerce tables, and SQL in MySQL.

Numbering follows the notebooks (`a1` … `a11`). Older NumPy notes still say “Assignment 6” and “Assignment 7”; those are `a7` and `a8`.

## Progress

| Area | Progress | Status |
|---|---:|---|
| Python | 5/5 | 🟢 |
| OOP | 0/1 | 🟡 |
| NumPy | 3/3 | 🟢 |
| Mathematics for ML | 1/1 | 🟢 |
| Pandas | 1/3 | 🟡 |
| SQL | 2/4 | 🟡 |
| Statistics | 0/2 | ⚪ |
| Dashboards | 0/1 | ⚪ |
| Machine Learning | 0/4 | ⚪ |
| GenAI | 0/3 | ⚪ |

🟢 done · 🟡 in progress · ⚪ not started

12 of 27 are done. OOP is the bank-account notebook already in the repo. 14 are still to write.

| # | Assignment | Covers |
|---|---|---|
| 1 | SQL subqueries, set operations, and normalization | Sessions 29–30 |
| 2 | SQL window functions, including `LAG` / `LEAD`, on an orders case study | Sessions 32–33 and 36 |
| 3 | Pandas group, merge, clean, and text on the Olist tables | Sessions 18–22 |
| 4 | Pandas EDA and chart choice with seaborn | Sessions 23–24 |
| 5 | Descriptive statistics, distributions, and Bayes | Sessions 37–39 |
| 6 | Sampling, hypothesis tests, correlation, and one A/B readout | Sessions 40–42 |
| 7 | One dashboard of those EDA answers | Sessions 43–48 |
| 8 | Regression: a real train/test split, a few features, linear vs ridge/lasso | Sessions 49–50, 58–59 |
| 9 | Logistic regression and metrics beyond accuracy | Sessions 51 and 53 |
| 10 | A tree that overfits, then random forest and gradient boosting | Sessions 52, 55–56 |
| 11 | KNN, SVM, and clustering, then a short error pass on the best model | Sessions 54, 57, 60 |
| 12 | An HTTP API checked against a schema, then one structured LLM call | Sessions 8–12 and 61–65 |
| 13 | Chunk, embed, retrieve, answer | Sessions 66–71 |
| 14 | A small Streamlit app over that RAG | Session 72 |

OOP is closed by rebuilding `BankAccount` once from memory, not by a second notebook. Linear algebra stays the short `a10` pass. Calculus, a separate FastAPI project, and an agent workshop are not in this list.

| Stage | Folder | Notebooks | State |
|---|---|---|---|
| Python fundamentals through data structures | `01-Python` | `a1`–`a5` | Written up and closed |
| OOP | `01-Python/06-OOP` | `a6` | Practice notebook, still open |
| NumPy | `02-NumPy` | `a7`–`a9` | Closed |
| Linear algebra | `03-Mathematics-for-ML` | `a10` | Practice notebook, still open |
| Pandas | `04-Pandas` | `a11` | Inspection and selection only |
| SQL | `05-SQL` | two `.sql` files | Basics, joins, filters, aggregates |

`01-Python/JupyterProject` and `JupyterProject1` are local PyCharm scratch projects. They are not part of this sequence.

## Python

`01-Python`. Assignments 1–5 use the built-in `csv` module only. Pandas, NumPy, Polars, `statistics`, and `collections.Counter` are left out so the steps stay visible.

### [Assignment 1 — Student Record Processor](01-Python/01-Python-Fundamentals/a1_StudentRecordProcessor.ipynb)

[Notes](01-Python/01-Python-Fundamentals/README_Assignment_1.md). Two small CSVs in `data/`: student records (`school`, `sex`, `age`, `address`, `studytime`, `failures`, `absences`, `passed`) and orders (`id`, `order_date`, `ship_mode`, `customer_id`, `sales`).

`csv.DictReader` yields strings. The notebook strips text, lowercases `passed`, casts counts to `int`, `sales` to `float`, and `order_date` to `datetime.date`. The lasting point is that a table is a list of dictionaries, and cleaning is part of loading.

### [Assignment 2 — Transaction Monitoring System](01-Python/02-Control-Flow/a2_TransactionMonitoringSystem.ipynb)

[Notes](01-Python/02-Control-Flow/README_Assignment_2.md). PaySim-style financial log, about 6 million rows, types `PAYMENT`, `TRANSFER`, `CASH_OUT`, `DEBIT`, and `CASH_IN`, with origin and destination balances plus `isFraud` and `isFlaggedFraud`. The CSV is gitignored because of its size, so a clone has the notebook and the notes only.

The pipeline is load, inspect, validate, clean, find duplicates, flag suspicious rows, aggregate by origin account, and write a report. Validation checks type, accounts, step, amount, and both balances, and catches `ValueError`, `TypeError`, and `KeyError` on bad rows. Duplicates are a set of `(step, type, amount, nameOrig, nameDest)`, one pass, expected O(n).

Suspicious rules ignore the fraud label: a very high amount, an origin balance that does not match the amount, an origin account emptied on `TRANSFER` or `CASH_OUT`, and a destination balance that does not match. A row is suspicious when several of those fire. The report then counts `isFraud` and `isFlaggedFraud` separately, so the rules and the label can be compared. Per-account stats are count, total, average, and suspicious count.

Keeping every row as a Python dict is fine for learning and heavy in memory at this size. That limit is called out in the notes.

### [Assignment 3 — Student Performance Analyzer](01-Python/03-Functions/03-Student-Performance-Analyzer.ipynb)

[Notes](01-Python/03-Functions/README_Assignment_3.md). Four hand-written students: name, age, marks. The subject is function design.

`validate_name`, `validate_age`, and `validate_marks` check type and range. `clean_student` normalizes one record. Stats are written by hand: average, highest, lowest, and a median from a sorted marks list. `filter_students` keeps a minimum mark. Grades are A 90–100, B 80–89, C 70–79, D 60–69, E below 60. `summary(students, passing_marks=40)` composes those into headcount, average, extremes, median, pass, fail, and a grade distribution.

Average, extremes, and filtering are one pass, O(n). Median sorts, O(n log n). The notes also list what to tighten later: stable return types, cleaning without mutating the original dict, and empty-name handling.

### [Assignment 4 — Customer Support Ticket Analyzer](01-Python/04-Data-Structures/a4_CustomerSupportTicketAnalyzer.ipynb)

[Notes](01-Python/04-Data-Structures/README_Assignment_4.md). 8,469 support tickets in `New folder/customer_support_tickets.csv`: type, status, priority, product, channel, response time, resolution time, satisfaction.

The question is which structure fits which job.

| Need | Structure | What the notebook found |
|---|---|---|
| Unique types, statuses, priorities, products | Set | 5 types, 3 statuses, 4 priorities, 42 products |
| How often each value appears | Dictionary | Refund request 1,752, technical issue 1,747, cancellation 1,695, product inquiry 1,641, billing 1,634. Statuses are nearly even (about 2,800 each). Priorities are nearly even (about 2,100 each). |
| Find a customer's or a product's tickets | Scan the list | O(n). `GoPro Hero` has 228 tickets. A missing name returns `[]`. |
| Duplicate ticket IDs | Two sets | 0 duplicates |
| All tickets for one customer | Dictionary of lists | 8,028 customers, 372 with more than one ticket |
| Repeated lookup by ticket ID | Dictionary | O(n) to build, O(1) average after that |
| Top ticket types | Count, then sort | Top 3 are refund, technical issue, cancellation. O(n + k log k) |

### [Assignment 5 — Transaction Data Optimizer](01-Python/05-Data-Structure-Optimization/a5_TransactionDataOptimizer.ipynb)

[Notes](01-Python/05-Data-Structure-Optimization/README_Assignment_5.md). Same PaySim file as assignment 2, first 1,000 rows, so the structures can be tested quickly. The CSV is gitignored.

On that sample: five types, PAYMENT 437, CASH_OUT 230, CASH_IN 183, TRANSFER 99, DEBIT 51. Those counts sum to 1,000. Each of the 1,000 origin accounts appears once, so the “multiple transactions” set is empty, and there are no duplicate composite keys and no fraudulent accounts in the slice. Frequencies and the account lookup are checked against each other. Edge tests cover an empty list, `k = 0`, `k = 1`, a large `k`, and an account that is not in the index.

Fraud work here counts the `isFraud` label by type and collects origin accounts. It is a count of a column, not a detector. The notes then say what this dictionary-of-lists approach costs on millions of rows, and name the next tools: indexes, SQL aggregation, chunking, streaming.

### [Assignment 6 — OOP practice](01-Python/06-OOP/a6_PythonOOPPractice.ipynb)

[Notes](01-Python/06-OOP/README.md). The same `BankAccount` class is rebuilt in steps: an empty class, `__init__`, `__repr__`, deposit and withdrawal, a balance read through a method, `__add__` so two accounts can be combined, then `saving_account(BankAccount)` with `super()` and `calculate_interest`.

The class covers constructors, class vs instance data, special methods, encapsulation, inheritance, and `super()`. The module note still marks the notebook in progress. It is practice code, not a banking app.

## NumPy

`02-NumPy`. Files are still loaded with `csv`. Numerical work is NumPy. Pandas and scikit-learn stay out.

### [Assignment 7 — Customer Churn Numerical Analyzer](02-NumPy/01-NumPy-Arrays/a7_CustomerChurnNumericalAnalyzer.ipynb)

[Notes](02-NumPy/01-NumPy-Arrays/README_Assignment_7.md). E-commerce customer churn. Numerical columns are Tenure, WarehouseToHome, NumberOfDeviceRegistered, SatisfactionScore, NumberOfAddress, Complain, DaySinceLastOrder, and CashbackAmount. Target is Churn. Rows with a missing number are dropped before the matrix is built.

`X` is the feature matrix and `y` is churn. The notebook works through:

- `shape`, `ndim`, `size`, `dtype`
- `X[0]` (first row), `X[:, 0]` (first column), and why `X[:][0]` is still the first row
- `axis=0` reduces rows to one value per column; `axis=1` reduces columns to one value per row
- Boolean masks combined with `&`, `|`, and `~` (`and` / `or` / `not` are the wrong operators on arrays)
- `np.where` to write new values, as opposed to a mask that selects rows
- A vectorized engagement score: tenure + devices + addresses − days since last order
- Broadcasting: `X - np.mean(X, axis=0)`, then a check that centered column means are about zero

The notes include a closed-book resit on the same file: high-value customers (cashback > 250 and tenure > 10), at-risk customers (satisfaction ≤ 2 and days since order > 10), engagement stats, and centering, with loops banned for the arithmetic.

### [Assignment 8 — Churn Analysis and Performance](02-NumPy/02-NumPy-Analysis-Performance/a8_CustomerChurnAnalysisPerformance.ipynb)

[Notes](02-NumPy/02-NumPy-Analysis-Performance/README_Assignment_8.md). Same churn file. This one applies the array operations to a comparison and a timer.

Standardization is `(X - mean) / std` per column. After it, each column is about mean 0 and standard deviation 1. Churn rate is `np.mean(y == 1)`. Feature means for churned and retained customers are compared as a description of the two groups.

A risk score uses `np.where`:

| Condition | Points |
|---|---:|
| Satisfaction ≤ 2 | +2 |
| Complain = 1 | +2 |
| Days since last order > 10 | +2 |
| Tenure < 5 | +1 |
| Addresses ≤ 1 | +1 |

Maximum is 8. Bands are 0–2 low, 3–4 medium, 5 or more high. Each band gets a customer count, a churned count, and a churn rate.

Timing uses 1,000,000 random values and `x**2 + 2x + 5`, once in a Python loop and once as an array expression. The two results are checked with `np.allclose`, and speedup is loop time divided by NumPy time.

### [Assignment 9 — Retail Sales Intelligence Engine](02-NumPy/03-Retail-Sales-Analysis/a9_RetailSalesIntelligenceEngine.ipynb)

Superstore-style `data/train.csv`: row and order ids, customer, ship mode, segment, geography, category, sub-category, product, sales, order date, ship date. There is no separate writeup in this folder. The notebook is the record.

Loading and blank-row removal are still Python. `Sales` is then one NumPy array. From that array the notebook reports sum, mean, median, min, max, and standard deviation; buckets under 100 and at 100, 500, 1,000, 5,000, and 10,000; percentiles 25 through 99; transactions at or above the 95th percentile; and the ten largest sales with the original rows.

Category, sub-category, and region breakdowns use a set of names and a NumPy summary (count, sum, mean, median, max) for each name, plus each region's share of total sales. Customers get a count, a total, and an average; a printed customer report; and a ranking by total sales.

Shipping uses `%d/%m/%Y`. The notebook finds days in transit, average and median by ship mode, the fastest and slowest shipments, and delays of 5 days or more (count, share, stats, and the first delayed rows). It also measures how much of revenue sits in the top 1% of transactions.

Part 20 repeats the million-value loop versus vectorized timing. The notebook ends with a final report: transactions, unique customers, revenue, average and median sale, top customer, and delayed shipments. Grouping keys is still a Python loop. The numeric reductions are NumPy.

## Mathematics for machine learning

### [Assignment 10 — Linear algebra practice](03-Mathematics-for-ML/01-Linear-Algebra/a10_PythonLinearAlgebraPractice.ipynb)

[Notes](03-Mathematics-for-ML/01-Linear-Algebra/README_Linear_Algebra.md). Small arrays written in the notebook, so each result can be checked by hand. Matplotlib is imported; the work itself is NumPy.

The examples are:

- Add, subtract, and scale sales vectors
- A dot product as features times weights: a car row (odometer, fuel efficiency, bhp, capacity, year) scored with a weight vector, and the same pattern as a simple email score
- Length with `np.linalg.norm`, division down to a unit vector, and cosine similarity between short-text, long-text, and cooking vectors
- Matrix multiply with `@`, transpose with `.T`, and the shapes of both
- A 5×5 user–movie rating matrix, every user converted to a unit vector, user-to-user cosine similarity, and a recommendation for Aisha from the closest other user

The module note still marks this practice as in progress. The examples are there to make scoring and nearest-neighbour recommendations readable as linear algebra, before any model library.

## Pandas

### [Assignment 11 — Retail DataFrame Explorer](04-Pandas/01-DataFrame-Fundamentals/a11_RetailDataFrameExplorer.ipynb)

Olist Brazilian e-commerce, under `04-Pandas/01-DataFrame-Fundamentals/data/`. The notebook loads five tables:

- `olist_customers_dataset.csv`
- `olist_orders_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_order_payments_dataset.csv`
- `olist_order_reviews_dataset.csv`

On customers and orders it checks `shape`, `columns`, `head`, `tail`, `info`, `describe` (including `include="object"`), `isnull().sum()`, `duplicated().sum()`, and `nunique()`. Selection so far is `iloc` (rows, columns, and integer lists) and `loc` (one row, a column list, and `customer_city == "franca"`). The city filter is where the notebook currently stops. There is no merge, groupby, or plot yet.

Four more Olist files are already in `data/` and are not loaded: geolocation, products, sellers, and `product_category_name_translation.csv`.

## SQL

`05-SQL`. MySQL, database `sql_remaster`. Each file creates its own tables, inserts a small set of rows, and answers questions on that set. Comments in the files record why a pattern is written that way (`IS NULL`, `COUNT(id)` versus `COUNT(*)`, `NOT IN` and NULL, `COALESCE` around arithmetic).

### [Basics, constraints, and joins](05-SQL/SQL_Basics_Constraints_and_Joins.sql)

Part 1 builds an `employees` table (`INT`, `VARCHAR`, `FLOAT`, `DATETIME`, `BOOLEAN` stored as tinyint), filters with `IS NULL`, then a `students` table with `CHAR` and `NOT NULL`, then `department` and `employee3` linked by a foreign key.

Part 2 replaces that with `departments`, `employees`, and `projects`, including holes on purpose: Finance has no employees, Kabir has `dept_id` NULL, Security Audit has no assignee, and `manager_id` is there for a self join. Aarav is the top manager.

| Question | What it forces |
|---|---|
| Employee name with department and location | `INNER JOIN` drops Kabir and Finance |
| Every employee, department if they have one | `LEFT JOIN` keeps Kabir |
| Every project, assignee if there is one | `LEFT JOIN` keeps Security Audit |
| Departments with nobody in them | Anti-join: `LEFT JOIN` plus `WHERE emp_id IS NULL` |
| Projects with nobody assigned | Same anti-join from the project side |
| Headcount per department, zeros included | `COUNT(e.emp_id)`, group by id and name |
| Project budget per employee | `COALESCE(SUM(budget), 0)` so a missing sum is 0 |
| Each employee and their manager's name | Self join, `LEFT JOIN` so Aarav stays |
| Project, employee, department, Bengaluru only | Three-table `INNER JOIN` |
| Employees paid more than their manager | Self join plus `salary` comparison. A follow-up `UPDATE` raises Kabir so the filter has a row to return |

### [Filtering, sorting, and aggregation](05-SQL/02_sql_filtering_and_operations.sql)

One `sales_orders` table, 12 rows: customer, city, category, product, quantity, unit price, discount, date, status. One city and some discounts are NULL.

The questions step up:

1. Distinct non-null cities, sorted
2. 2nd and 3rd highest `unit_price` with `ORDER BY`, `LIMIT`, and `OFFSET`
3. February 2025 orders whose quantity is between 2 and 5
4. Bengaluru, Mumbai, or Delhi, excluding cancelled and returned. The note warns that a NULL inside `NOT IN` wipes the result
5. Names starting with `A`, or with `a` as the second letter (`LIKE 'A%'` / `LIKE '_a%'`)
6. Electronics over 10,000, or furniture that is not cancelled
7. City filled with `COALESCE`, net total `(quantity * unit_price) - discount`, NULL discount treated as 0 with `IFNULL`
8. Budget / Mid-Range / Premium from `unit_price` with `CASE`
9. One summary row for delivered orders: count, quantity, average, min, max
10. Orders and gross revenue by category, highest revenue first
11. Status counts down the page with `GROUP BY`, and the same idea across one row with `SUM(CASE WHEN ...)`
12. Top 2 cities by 2025 net revenue, null cities and cancelled orders removed. Filter, group, aggregate, sort, then `LIMIT`

## How a folder is laid out

An assignment folder holds the notebook, a `data/` directory when the file is external, and a markdown note when one was written. Assignment 9 and assignment 11 have the notebook only. SQL is two scripts and no notebook.

The large PaySim CSV used by assignments 2 and 5 is listed in `.gitignore` and is not in the Git history. Everything else linked above is in the repository.
