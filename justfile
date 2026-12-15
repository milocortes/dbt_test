set dotenv-load

default:
    @just --list

serve:
  @echo "Starting server with database $DATABASE_ADDRESS on port $SERVER_PORT"

[working-directory: 'dlnerds_store']
compile:
  uv run dbt compile
  cp target/manifest.json .

[working-directory: 'dlnerds_store']
doc-generate:
  uv run dbt docs generate

