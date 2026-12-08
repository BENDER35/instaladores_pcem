#!/bin/bash
# Script de mirror automático bidireccional entre GitHub y GitLab
# Configura y sincroniza un repositorio en GitHub con uno en GitLab

set -e

# Configuración
GITHUB_REPO="https://github.com/usuario/repo.git"
GITLAB_REPO="https://gitlab.com/usuario/repo.git"
GITHUB_TOKEN="TU_TOKEN_GITHUB_AQUI"
GITLAB_TOKEN="TU_TOKEN_GITLAB_AQUI"

# Directorios
LOCAL_REPO="/home/bender/Descargas/instaladores_pcem"

echo "=== Mirror Automático PCEM e 86box ==="
echo ""

# Verificar si es un repo de Git
if [ ! -d "$LOCAL_REPO/.git" ]; then
    echo "Error: No se encuentra directorio .git en $LOCAL_REPO"
    exit 1
fi

cd "$LOCAL_REPO"

# Función para push a GitHub
push_github() {
    echo "Enviando a GitHub..."
    git push "https://$GITHUB_TOKEN@$GITHUB_REPO" master 2>/dev/null || \
    git push "https://$GITHUB_TOKEN@$GITHUB_REPO" main 2>/dev/null || \
    echo "Intento push a GitHub finalizado"
}

# Función para push a GitLab
push_gitlab() {
    echo "Enviando a GitLab..."
    git push "https://$GITLAB_TOKEN@$GITLAB_REPO" master 2>/dev/null || \
    git push "https://$GITLAB_TOKEN@$GITLAB_REPO" main 2>/dev/null || \
    echo "Intento push a GitLab finalizado"
}

# Sincronización GitHub -> GitLab
echo "Sincronizando GitHub -> GitLab..."
git fetch github
git reset --hard github/master 2>/dev/null || git reset --hard github/main 2>/dev/null || echo "Usando estado local"
push_gitlab

# Sincronización GitLab -> GitHub
echo "Sincronizando GitLab -> GitHub..."
git fetch gitlab
git reset --hard gitlab/master 2>/dev/null || git reset --hard gitlab/main 2>/dev/null || echo "Usando estado local"
push_github

echo ""
echo "=== Mirror sincronizado ==="
echo "Verifique ambos repositorios para confirmar los cambios."