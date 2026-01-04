PY=python3

install:
	pip install --upgrade pip && \
		pip install black pylint pytest

test:
	$(PY) -m pytest -vv testpytest.py

format:
	~/.local/bin/black *.py


lint:
	pylint --disable=R,C testlint.py

all: install lint test
