
up:
	docker compose up -d

stop:
	docker compose down

ingest:
	python ingestion/batch/download_nyc_taxi.py

transform:
	python spark/jobs/batch_transform.py

dbt:
	@echo "Run dbt build (local DuckDB) - see dbt/README.md"

demo:
	python streaming/producer/producer.py & python streaming/consumer/consumer.py
