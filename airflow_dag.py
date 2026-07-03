from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    'owner': 'rajat_kshirsagar',
    'depends_on_past': False,
    'start_date': datetime(2026, 1, 1),
    'email_on_failure': True,
    'retries': 2,
    'retry_delay': timedelta(minutes=5),
}

with DAG(
    'enterprise_rideshare_pipeline',
    default_args=default_args,
    description='Production Orchestration DAG for Ride-Sharing Analytics Platform',
    schedule_interval='@daily',
    catchup=False,
) as dag:

    # 1. Load Step (Simulated raw data ingestion gate)
    task_load_raw = BashOperator(
        task_id='load_raw_data',
        bash_command='echo "Simulating raw data ingestion into Snowflake completed."',
    )

    # 2. dbt Run Step (Builds Staging & Incremental Marts)
    task_dbt_run = BashOperator(
        task_id='dbt_run',
        bash_command='cd /path/to/your/my_dbt_proj && dbt run',
    )

    # 3. dbt Test Step (Executes Data Quality and dbt-expectations Gates)
    task_dbt_test = BashOperator(
        task_id='dbt_test',
        bash_command='cd /path/to/your/my_dbt_proj && dbt test',
    )

    # 4. Snapshot Step (Captures SCD Type 2 Driver History)
    task_dbt_snapshot = BashOperator(
        task_id='dbt_snapshot',
        bash_command='cd /path/to/your/my_dbt_proj && dbt snapshot',
    )

    # 5. Publish Step (Final metadata synchronization step)
    task_publish = BashOperator(
        task_id='publish_metrics',
        bash_command='echo "Pipeline fully orchestrated. Lineage metadata published via Elementary."',
    )

    # Establish the production workflow execution chain
    task_load_raw >> task_dbt_run >> task_dbt_test >> task_dbt_snapshot >> task_publish