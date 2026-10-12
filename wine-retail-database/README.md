# Wine Retail Database

A relational database design and analysis project for a multi-state wine retailer that sells through stores, online, and by phone, and also runs subscription wine clubs. The project covers the full database workflow: requirements, ER modeling, a 26-table MySQL schema, a synthetic dataset of about 35,000 rows, and ten analytical SQL queries that answer real business questions.

**Course:** CIS 9340 — Principles of Database Management, Baruch College

## Business scenario

A wine store is expanding to several states and operates two business models:

- **Direct sales:** customers buy in the store, online, or by phone, and either pick up or have the order delivered.
- **Subscriptions:** customers join a wine club and receive a set of bottles on a schedule. The owner can add a plan, set its price, and choose the number of bottles at any time.

The system also has to keep one shared inventory across store and online sales, record which channel each transaction came from, model suppliers and the purchases made from them, and handle several payment methods.

## Data model

26 tables, built in MySQL Workbench ([`model/Winery_Project.mwb`](model/Winery_Project.mwb)) and rendered below from that model.

![Entity relationship diagram](images/er_diagram.png)

How the requirements map to the design:

| Requirement | How the model handles it |
|---|---|
| Sales through several channels | `Sale.channel` (`in_store`, `online`, `phone`) plus `Sale.store_id` on every order |
| One inventory for store and online | A single `Inventory` table keyed by wine and store, with a reorder threshold and reorder quantity |
| Many-to-many orders and wines | Junction table `WineSale` stores quantity and the price charged at the time of sale |
| Flexible subscription plans | `SubscriptionPlan` holds price and billing schedule; `CustomerSubscriptionPlan` tracks each member's status and dates |
| Suppliers and purchasing | `Supplier`, `Purchase`, `PurchaseLineItem`, and the `SupplierPurchase` junction table |
| Several payment methods | `PaymentMethod` lookup and `Payment` linked to each order |
| Geography without repeated text | Normalized chain `Country → City → ZipCode → Address`, shared by customers, stores, employees, and suppliers |
| Beyond the brief | Returns, reviews, discount codes, and employees |

## Data

The dataset is fully synthetic, generated with [Fabricate](https://fabricate.tonic.ai). It spans January 2024 to May 2026 and includes 2,000 customers, 320 wines, 5 stores, 5,000 orders with 10,728 order lines, and 4,894 payments. Order subtotals match their line items in every case. No real customer, employee, or payment information is included.

## Run it yourself

The SQL uses window functions and CTEs, so it needs MySQL 8.0 or later. It was tested on MariaDB 10.11.

```bash
mysql -u <user> -p < sql/schema.sql              # creates the wine_retail database and 26 tables
mysql -u <user> -p wine_retail < sql/data.sql    # loads the synthetic data
mysql -u <user> -p < sql/queries.sql             # runs the 10 analytical queries
```

`sql/data.sql` is the Fabricate export with one change: its ISO-8601 timestamps (`2025-12-16T11:01:55Z`) were converted to MySQL format (`2025-12-16 11:01:55`) so they load into a `TIMESTAMP` column.

## What the queries show

All ten queries are in [`sql/queries.sql`](sql/queries.sql) and their output is saved in [`sql/query_results.txt`](sql/query_results.txt). Revenue means subtotal plus tax on completed orders. The figures come from synthetic data, so they illustrate the analysis rather than describe a real business.

**Revenue by channel:** in-store is the largest channel, but online orders are nearly as large on average.

| Channel | Orders | Revenue | Avg order | Share |
|---|---:|---:|---:|---:|
| In store | 2,454 | $584,152 | $238.04 | 54.2% |
| Online | 1,644 | $388,961 | $236.59 | 36.1% |
| Phone | 486 | $105,032 | $216.12 | 9.7% |

**Subscription plans:** the two premium plans each bring in about $4,400 per month with 22 active members apiece, about five times the Basic plan.

| Plan | Billing | Active members | Monthly recurring revenue |
|---|---|---:|---:|
| Wine Club Elite | Monthly | 22 | $4,399.78 |
| Vintage Reserve | Quarterly | 22 | $4,392.67 |
| Wine Club Premium | Monthly | 19 | $1,899.81 |
| Sommelier's Selection | Quarterly | 22 | $1,099.93 |
| Wine Club Basic | Monthly | 17 | $849.83 |

**Other analyses:** month-over-month revenue growth with `LAG`, top wines by revenue with origin, revenue by store location, low-stock inventory by store, payment method mix, refund rate by channel (4.0% to 5.3%), top customers ranked with `RANK`, and average review rating by wine category.

## Repository contents

| Path | Description |
|---|---|
| [`model/Winery_Project.mwb`](model/Winery_Project.mwb) | MySQL Workbench model (open in MySQL Workbench) |
| [`images/er_diagram.png`](images/er_diagram.png) | ER diagram rendered from the model |
| [`sql/schema.sql`](sql/schema.sql) | `CREATE TABLE` statements with primary and foreign keys, generated from the model |
| [`sql/data.sql`](sql/data.sql) | Synthetic data for all 26 tables |
| [`sql/queries.sql`](sql/queries.sql) | Ten analytical queries with comments |
| [`sql/query_results.txt`](sql/query_results.txt) | Output of the queries |

## Tools

MySQL, SQL (joins, CTEs, window functions, aggregation), MySQL Workbench, Fabricate for synthetic data
