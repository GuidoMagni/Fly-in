.PHONY: run install debug clean lint lint-strict

MAP ?= *.txt

run:
	python3 main.py $(MAP)

install:
	python3 -m pip install flake8 mypy

debug:
	python3 -m pdb main.py $(MAP)

clean:
	rm -rf __pycache__ .mypy_cache .pytest_cache

lint:
	flake8 .
	mypy . --warn-return-any --warn-unused-ignores --ignore-missing-imports --disallow-untyped-defs --check-untyped-defs

lint-strict:
	flake8 .
	mypy . --strict
