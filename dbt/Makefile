.PHONY: deps seed run test docs lint fix clean all check

deps:
	dbt deps

seed:
	dbt seed

run:
	dbt run

test:
	dbt test

unit-test:
	dbt test --select test_type:unit

docs:
	dbt docs generate

serve:
	dbt docs serve

lint:
	sqlfluff lint models/ macros/ --dialect clickhouse

fix:
	sqlfluff fix models/ macros/ --dialect clickhouse

all: deps seed run test docs
	@echo "Full pipeline completed!"

pre-commit-install:
	pre-commit install

pre-commit-run:
	pre-commit run --all-files
