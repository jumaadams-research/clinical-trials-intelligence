.PHONY: install lint test test-fast demo pipeline train serve dashboard docker clean

install:            ## dev install (add [text] for sentence-transformers)
	pip install -e ".[dev]" && pre-commit install

lint:
	ruff check src tests && ruff format --check src tests && mypy

test-fast:          ## unit tests only (seconds)
	pytest -m "not slow"

test:               ## everything, incl. end-to-end platform build (~1-2 min)
	pytest --cov=ctip --cov-report=term-missing

demo:               ## full offline run on the synthetic registry
	CTIP_SYNTHETIC=1 ctip nightly --history-limit 30000

pipeline:           ## full run against the live ClinicalTrials.gov API
	ctip nightly

train:
	ctip train

serve:
	ctip serve

dashboard:
	cd dashboard && npm ci && npm run sources && npm run dev

docker:
	docker compose build

clean:
	rm -rf data artifacts dbt/target dbt/logs .pytest_cache .mypy_cache .ruff_cache
