
# Sushant's Data Engineering Monorepo (Zoomcamp-style)

**One-liner:** A complete, dockerized data platform you can run locally: Airflow, MinIO, Redpanda (Kafka), Postgres, Spark-style transforms, dbt marts, and Metabase dashboards — with room to plug in your **Retail / Airport / AML** projects.

![Last Update](https://img.shields.io/badge/Last%20Update-2025--08--08-blue) ![Python](https://img.shields.io/badge/python-3.10%2B-lightgrey) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

## Executive Summary
- **Problem:** Interviewers want to see real, end-to-end delivery (not isolated scripts).
- **Approach:** Zoomcamp-inspired monorepo with local infra (no cloud keys) + reproducible demos.
- **Outcome:** One `make up` to launch, `make ingest` → `make transform` → `make dbt` → dashboards.

## Architecture
![Architecture](docs/images/architecture.png)

## Quick Start (no coding)
```bash
make up             # starts Airflow, MinIO, Postgres, Redpanda, Metabase
make ingest         # prepares raw area (add CSVs later)
make transform      # writes silver/gold demo outputs
make dbt            # builds a simple mart in DuckDB
make demo           # runs streaming producer + consumer (simulated)
```
- Airflow: http://localhost:8080  (admin/admin)  
- Metabase: http://localhost:3000  
- MinIO Console: http://localhost:9001  (minio/minio123)

## Where your real projects fit
- **Retail (RedPico):** place raw sales/inventory into `storage/raw/retail/` and transform with `spark/jobs/` (add a new job).  
- **Airport Ops:** add `ingestion/batch/pearson_ingest.py`, join incidents & flights, and wire a DAG.  
- **AML Datamart:** enrich trades with KYC in `spark/jobs/aml_features.py` and model with dbt/ML notebooks.

## Business Impact (why this convinces hiring managers)
- Proves end-to-end orchestration & reproducibility.
- Shows you can operate a lakehouse-ish stack and build marts for BI.
- Easy to add domain-specific demos (retail/airport/AML) without changing infra.

## Roadmap
- Add Great Expectations suites for DQ.
- Add real Kafka wiring (topic create, produce/consume with `confluent-kafka`).
- Add dbt tests & exposures; Metabase seed dashboards.
- Add Terraform stubs for Azure/AWS resource mirrors.

## Topics
`data-engineering, etl, airflow, kafka, redpanda, minio, s3, postgres, duckdb, dbt, analytics, portfolio-project`
