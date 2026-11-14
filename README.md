# Create a Python 3.12 virtual environment from the project root:
/opt/homebrew/bin/python3.12 -m venv .venv312

# Activate the environment:
source .venv312/bin/activate

# Upgrade pip:
python -m pip install --upgrade pip

# Install the local package and its dependencies from pyproject.toml,
# plus ipykernel and pytest from requirements.txt:
python -m pip install -r requirements.txt

