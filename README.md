# Automated Job postings Pipeline (v1) - dbt & Duckdb 

![dbt pipeline diagram](img/dbt_pipeline.png)

# dbt DuckDB Analytics Pipeline

An automated analytics engineering pipeline built with **dbt, DuckDB, Python, and UV**, transforming real-world job posting data into tested analytical models.

The pipeline downloads raw data, transforms it into analytical insights, validates data quality, and publishes the production warehouse through GitHub Actions.

- Transforms raw job postings into tested and documented analytical models.
- Uses separate development and production environments with DuckDB.
- Automates data ingestion, transformation, and warehouse publishing.
- Runs automatically on every push to `master` and every Monday.

---

## What I Built

| What I Built | How I Implemented It | Where to Look |
|---|---|---|
| **Data pipeline** | Raw data → dbt models → analytical tables | [`analytics/models/`](analytics/models/) |
| **Data ingestion** | Python script downloads raw datasets | [`download_data.py`](scripts/download_data.py) |
| **Data transformations** | SQL models using dbt | [`analytics/models/`](analytics/models/) |
| **Data quality tests** | `not_null`, `unique`, `accepted_values`, `relationships` | [`schema.yml`](analytics/models/schema.yml) |
| **Reusable SQL logic** | Custom dbt macros | [`analytics/macros/`](analytics/macros/) |
| **Environments** | Separate development and production profiles | [`profiles.yml`](ci/profiles.yml) |
| **Workflow automation** | Build, test, and publish using GitHub Actions | [`dbt-ci.yml`](.github/workflows/dbt-ci.yml) |
 | **Live dbt Documentation** | Published interactive documentation with model lineage and dependencies | [View Live Docs](https://azizfaisal266.github.io/dbt_duckdb_pipeline/) |
| **Published warehouse** | Production DuckDB database uploaded as a GitHub Release asset | [GitHub Releases](https://github.com/Azizfaisal266/dbt_duckdb_pipeline/releases) |

---

## The dbt Pipeline

The pipeline transforms raw job posting data into analytical models using dbt and DuckDB.

### Data Models

| Model | Description | Materialization |
|---|---|---|
| `job_postings` | Cleaned job posting data | View |
| `Top_locations` | Identifies locations with the highest job posting counts | Table |
| `jobs_per_month` | Analyzes monthly job posting trends by role | Table |
| `monthly_summary` | Provides aggregated monthly job posting metrics | Table |

### dbt Features

| dbt Feature | Implementation |
|---|---|
| Sources | Declares raw data sources in `sources.yml` |
| Model dependencies | Uses `ref()` to define dependencies between models |
| Materializations | Uses views and tables depending on model requirements |
| Data tests | Validates data using built-in dbt tests |
Live dbt Documentation

Explore the published dbt documentation, including model descriptions, dependencies, and lineage
| Macros | Reuses SQL logic through custom macros |
| Environments | Separates development and production targets |

`dbt build` executes model transformations and data tests, ensuring that the pipeline produces reliable analytical outputs.

---
### dbt Documentation & DAG

The dbt documentation provides an overview of the models and their dependencies.

Generate and view the documentation locally:

```bash
uv run dbt docs generate
uv run dbt docs serve
```

#### Model Lineage (DAG)

![dbt model lineage DAG](img/DAG_pipeline.JPG)

## Data Quality

Data quality is an essential part of the pipeline.

The project implements four types of tests:

- **not_null:** Ensures important columns contain no missing values.
- **unique:** Checks that key columns contain unique values.
- **accepted_values:** Validates permitted values in categorical columns.
- **relationships:** Checks referential integrity between related models.

### Production Build Results

The following results were obtained from a successful local production build.

| Metric | Result |
|---|---:|
| Models processed | 4 |
| Tests executed | 19 |
| Successful operations | 23 |
| Failed operations | 0 |
| Execution time | 13.5 seconds |

```text
Finished 'build' successfully for target 'prod'

Processed: 4 models | 19 tests
Summary: 23 total | 23 success
```

---

## Production Automation

The pipeline is automated using GitHub Actions.

### Workflow Triggers

| Trigger | What Happens |
|---|---|
| Push to `master` | Runs the complete pipeline |
| Weekly schedule | Rebuilds the warehouse every Monday |
| Manual execution | Allows running the workflow from GitHub Actions |

### Automated Workflow

On each execution, GitHub Actions:

1. Checks out the repository.
2. Sets up the UV environment.
3. Installs project dependencies.
4. Downloads the raw datasets.
5. Executes `dbt build` using the production profile.
6. Publishes `prod.duckdb` as a GitHub Release asset.

The workflow runs on GitHub-hosted Ubuntu runners, without requiring a local machine to remain running.

---

## Query the Warehouse

The production warehouse is published as a GitHub Release asset.

You can query it directly using DuckDB and the `httpfs` extension, without downloading the database manually.

Install DuckDB: [DuckDB Installation](https://duckdb.org/docs/installation/)

Inside a DuckDB session:

```sql
INSTALL httpfs;
LOAD httpfs;

ATTACH 'https://github.com/Azizfaisal266/dbt_duckdb_pipeline/releases/download/warehouse/prod.duckdb' AS jobs;

USE jobs;

SHOW TABLES;

SELECT * FROM Top_locations;

SELECT * FROM monthly_summary;
```

The warehouse URL points to the `prod.duckdb` asset published in the GitHub Release named `warehouse`.

---

## Run It Yourself

### Prerequisites

- Python
- UV
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/Azizfaisal266/dbt_duckdb_pipeline.git

cd dbt_duckdb_pipeline
```

### 2. Install Dependencies

```bash
uv sync
```

### 3. Download Raw Data

```bash
uv run python scripts/download_data.py
```

### 4. Navigate to the dbt Project

```bash
cd analytics
```

### 5. Run the Development Pipeline

```bash
uv run dbt debug

uv run dbt build
```

### 6. Run the Production Pipeline

```bash
uv run dbt debug --profiles-dir ../ci

uv run dbt build --profiles-dir ../ci
```

---

### 7. Generate dbt Documentation

```bash
uv run dbt docs generate
uv run dbt docs serve
```

## Project Structure

```text
dbt_duckdb_pipeline/
│
├── .github/
│   └── workflows/
│       └── dbt-ci.yml
│
├── analytics/
│   ├── models/
│   │   ├── job_postings.sql
│   │   ├── Top_locations.sql
│   │   ├── jobs_per_month.sql
│   │   ├── monthly_summary.sql
│   │   ├── schema.yml
│   │   └── sources.yml
│   │
│   ├── macros/
│   └── dbt_project.yml
│
├── ci/
│   └── profiles.yml
│
├── data/
│   ├── raw/
│   ├── dev.duckdb
│   └── prod.duckdb
│
├── img/
│   └── dbt_pipeline.png
│
├── scripts/
│   └── download_data.py
│
├── src/
├── pyproject.toml
├── uv.lock
└── README.md
```

---

## Key Takeaways

This project demonstrates practical experience in analytics engineering, including:

- Building reproducible data pipelines.
- Transforming raw data into analytical models.
- Applying automated data quality testing.
- Managing development and production environments.
- Using DuckDB as an analytical warehouse.
- Managing Python dependencies with UV.
- Automating data workflows with GitHub Actions.

## Repository

[View the GitHub Repository](https://github.com/Azizfaisal266/dbt_duckdb_pipeline)
