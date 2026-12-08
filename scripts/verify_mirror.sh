#!/bin/bash
# Script de verificación del mirror automático bidireccional
# Verifica que ambos repositorios (GitHub y GitLab) estén sincronizados

set -e

LOCAL_REPO="/home/bender/Descargas/instaladores_pcem"

echo "=== Verificación de Mirror PCEM e 86box ==="
echo ""

cd "$LOCAL_REPO"

if [ ! -d ".git" ]; then
    echo "Error: No se encuentra directorio .git"
    exit 1
fi

# Obtener ramas remotas
GITHUB_STATUS="No configurado"
GITLAB_STATUS="No configurado"

if git remote | grep -q "github"; then
    GITHUB_STATUS="Conectado"
    echo "✓ Repositorio GitHub detectado"
    # Último commit de GitHub
    GITHUB_COMMIT=$(git log -1 --format="%H %s" github/master 2>/dev/null || git log -1 --format="%H %s" github/main 2>/dev/null || echo "Sin commits")
    echo "  Último commit: $GITHUB_COMMIT"
fi

if git remote | grep -q "gitlab"; then
    GITLAB_STATUS="Conectado"
    echo "✓ Repositorio GitLab detectado"
    # Último commit de GitLab
    GITLAB_COMMIT=$(git log -1 --format="%H %s" gitlab/master 2>/dev/null || git log -1 --format="%H %s" gitlab/main 2>/dev/null || echo "Sin commits")
    echo "  Último commit: $GITLAB_COMMIT"
fi

# Comparar commits locales con remotos
LOCAL_COMMIT=$(git log -1 --format="%H %s")

echo ""
echo "Estado de sincronización:"
echo "  Local: $LOCAL_COMMIT"

if [ "$GITHUB_STATUS" = "Conectado" ] && [ "$GITLAB_STATUS" = "Conectado" ]; then
    # Verificar si están sincronizados
    GITHUB_PUSH=$(git log --oneline github/master..HEAD 2>/dev/null | wc -l)
    GITLAB_PUSH=$(git log --oneline gitlab/master..HEAD 2>/dev/null | wc -l)
    
    if [ "$GITHUB_PUSH" -eq 0 ] && [ "$GITLAB_PUSH" -eq 0 ]; then
        echo "  ✓ GitHub y GitLab están sincronizados con el local"
    else
        echo "  ⚠ Hay diferencias por sincronizar"
        if [ "$GITHUB_PUSH" -gt 0 ]; then
            echo "    - GitHub necesita $GITHUB_PUSH commit(s) más"
        fi
        if [ "$GITLAB_PUSH" -gt 0 ]; then
            echo "    - GitLab necesita $GITLAB_PUSH commit(s) más"
        fi
    fi
fi

echo ""
echo "Remotos configurados:"
git remote -v