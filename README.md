# To create a new Python Env with the last version:

/opt/homebrew/bin/python3.12 -m venv .venv312
source .venv312/bin/activate

python -m pip install --upgrade pip
python -m pip install -r requirements.txt

You can now select this venv from the kernel in the Jupyter Notebook in VS Code.

