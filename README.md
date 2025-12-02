# Fraud Analytics dbt Project

## Versions
- `dbt-core`: >=1.8.0
- `dbt-clickhouse`: >=1.8.0

## Project Structure

```
mts25_mlops_hw4/
├── docker-compose.yml    # Main compose file
├── dbt/                  # dbt project
│   ├── models/
│   │   ├── sources/
│   │   ├── staging/
│   │   └── marts/
│   ├── macros/
│   ├── tests/
│   └── seeds/
└── prev_hw/              # Previous homework (ClickHouse data)
```

## Models

### Staging
- `stg_transactions` - Cleaned transaction data with amount bucketing

### Marts (6 витрин)
1. `mart_daily_state_metrics` - Daily metrics by state
2. `mart_fraud_by_category` - Fraud analysis by category
3. `mart_fraud_by_state` - Geographic fraud distribution
4. `mart_customer_risk_profile` - Customer risk segmentation
5. `mart_hourly_fraud_pattern` - Temporal fraud patterns
6. `mart_merchant_analytics` - Merchant performance analytics

## Custom Macros
- `amount_bucket` - Segments amounts into micro/small/medium/large/xlarge
- `risk_level` - Classifies fraud rate into HIGH/MEDIUM/LOW

## Tests
- **Schema tests**: not_null, unique, accepted_values, dbt_expectations
- **Singular tests**: assert_no_negative_amounts, assert_fraud_rate_bounds, etc.
- **Unit tests**: test_amount_bucket (5 tests)

## Packages
- dbt_utils
- dbt_date
- dbt_expectations

## Quick Start

```bash
# From project root
docker-compose up -d zookeeper kafka clickhouse
sleep 10

# Create tables
docker exec -i clickhouse clickhouse-client --user click --password click < prev_hw/clickhouse_ddl.sql

# Load data
docker-compose up load_to_kafka
```

## Run dbt locally

```bash
cd dbt/
pip install -r requirements.txt

export CLICKHOUSE_HOST=localhost
export CLICKHOUSE_USER=click
export CLICKHOUSE_PASSWORD=click

make all
```

## Makefile Commands

```bash
make deps                # Install dbt packages
make seed                # Load seed data
make run                 # Run all models
make test                # Run all tests
make docs                # Generate documentation
make serve               # Serve docs locally
make lint                # Run sqlfluff
make fix                 # Auto-fix SQL
make all                 # Full pipeline
make pre-commit-install  # Install pre-commit hooks
make pre-commit-run      # Run pre-commit hooks
```
