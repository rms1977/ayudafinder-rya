#!/bin/bash
set -e
echo "========================================"
echo "  DEPLOY AUTOMATICO AYUDAFINDER RYA"
echo "========================================"
cd ~/ayudafinder-rya
echo "[1/6] Inicializando Git..."
git init 2>/dev/null || true
git add .
git commit -m "Deploy AyudaFinder RYA v1.0" 2>/dev/null || true
echo "[2/6] Creando repo en GitHub..."
gh repo create ayudafinder-rya --public --source=. --remote=origin --push 2>/dev/null || {
  echo "Repo ya existe, configurando remote..."
  git remote remove origin 2>/dev/null || true
  git remote add origin https://github.com/rms1977/ayudafinder-rya.git
  git branch -M main
  git push -u origin main --force
}
echo "[3/6] Subiendo archivos..."
git push -u origin main --force 2>/dev/null || git push origin main --force
echo "[4/6] Activando GitHub Pages via API..."
gh api repos/rms1977/ayudafinder-rya/pages -X POST -f source='{"branch":"main","path":"/"}' 2>/dev/null || echo "Pages ya activado o necesita activacion manual"
echo ""
echo "========================================"
echo "  DEPLOY COMPLETADO"
echo "========================================"
echo "URL: https://rms1977.github.io/ayudafinder-rya"
echo ""
echo "Si la URL no funciona en 2 minutos:"
echo "1. Ve a github.com/rms1977/ayudafinder-rya"
echo "2. Settings -> Pages"
echo "3. Source: Deploy from a branch"
echo "4. Branch: main -> / (root) -> Save"
echo "========================================"
