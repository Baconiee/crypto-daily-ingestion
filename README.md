# Crypto Daily Ingestion

This project is a Python data pipeline that retrieves cryptocurrency market data from the CoinGecko API and stores it in PostgreSQL.

Each run records the extracted data in a raw (bronze) table, validates the records, saves rejected rows with their reasons, and transforms accepted rows into a structured market snapshot table (silver). A run log tracks the total, accepted, and rejected row counts.

The silver table's grain is one row per cryptocurrency per pipeline run; the bronze table stores one raw API record per row.

The project is also a learning exercise in using PostgreSQL with Python, connecting to a database, creating tables, and organizing extraction, validation, transformation, and database operations into separate modules.
