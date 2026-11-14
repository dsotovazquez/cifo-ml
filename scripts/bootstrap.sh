#!/usr/bin/env bash
# Uso: bash bootstrap_ml.sh [directorio-del-proyecto]
set -euo pipefail

if [[ $# -gt 1 ]]; then
    printf 'Uso: bash %s [directorio-del-proyecto]\n' "$0" >&2
    exit 1
fi

target="${1:-.}"
mkdir -p -- "$target"
cd -- "$target"
printf 'Preparando: %s\n' "$PWD"

# Lee el contenido desde stdin; conserva los archivos existentes.
create_file() {
    local path="$1"
    if [[ -e "$path" || -L "$path" ]]; then
        printf 'Conservado: %s\n' "$path"
        cat > /dev/null
    else
        (set -o noclobber; cat > "$path")
        printf 'Creado: %s\n' "$path"
    fi
}

mkdir -p src/cifo_ml tests artifacts data/raw data/processed \
    notebooks/01_business_understanding \
    notebooks/02_data_understanding \
    notebooks/03_data_preparation \
    notebooks/04_modeling \
    notebooks/05_evaluation

create_file pyproject.toml <<'EOF'
[build-system]
requires = ["setuptools>=64"]
build-backend = "setuptools.build_meta"

[project]
name = "cifo-ml"
version = "0.1.0"
description = "Código reutilizable para las prácticas de Machine Learning"
requires-python = ">=3.10"
dependencies = [
    "numpy",
    "pandas",
    "matplotlib",
    "scikit-learn",
]

[tool.setuptools.packages.find]
where = ["src"]

[tool.pytest.ini_options]
testpaths = ["tests"]
EOF

create_file requirements.txt <<'EOF'
-e .
ipykernel
seaborn
pytest
EOF

create_file src/cifo_ml/__init__.py <<'EOF'
"""Código compartido por los notebooks del proyecto CIFO ML."""
EOF

create_file src/cifo_ml/data.py <<'EOF'
"""Carga y validación de datos."""

from pathlib import Path

import pandas as pd


def cargar_csv(ruta: str | Path, **kwargs) -> pd.DataFrame:
    """Carga un CSV desde una ruta proporcionada por quien llama."""
    return pd.read_csv(ruta, **kwargs)
EOF

create_file src/cifo_ml/preprocessing.py <<'EOF'
"""Transformaciones reutilizables y construcción de pipelines.

Ajusta las transformaciones que aprenden parámetros solo con entrenamiento.
"""
EOF

create_file src/cifo_ml/evaluation.py <<'EOF'
"""Métricas y evaluación de modelos."""
EOF

create_file src/cifo_ml/plotting.py <<'EOF'
"""Funciones reutilizables de visualización."""
EOF
