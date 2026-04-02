#!/bin/bash
# ============================================================================
# Wrapper script — TP IA & Cell Biology (GSE154918)
# Environnement R + JupyterLab via conda-forge
#Auteur: Marwa ZIDI
# ============================================================================

USER=$1
PASSWORD=$2

echo "=========================================="
echo "DÉMARRAGE — $(date)"
echo "=========================================="

set -e

# Source conda
source /opt/conda/etc/profile.d/conda.sh 2>/dev/null || true
export PATH="/opt/conda/bin:$PATH"

# ============================================================================
# VÉRIFICATION DES PACKAGES R
# ============================================================================

echo ""
echo "📦 Vérification de l'environnement R..."

Rscript -e "
pkgs <- c('tidyverse', 'tidymodels', 'glmnet', 'ranger', 'pheatmap', 'broom')
for (p in pkgs) {
  if (requireNamespace(p, quietly = TRUE)) {
    cat('  ✅', p, '\n')
  } else {
    cat('  ❌', p, '— MANQUANT\n')
  }
}
"

# ============================================================================
# VÉRIFICATION DES DONNÉES
# ============================================================================

echo ""
echo "📂 Données disponibles dans /root/data :"
ls /root/data/ 2>/dev/null && echo "  ✅ Fichiers présents" || echo "  ⚠️  Répertoire vide ou absent"

# ============================================================================
# MESSAGE D'ACCUEIL
# ============================================================================

echo ""
echo "=========================================="
echo "  🤖 TP IA & BIOLOGIE CELLULAIRE — PRÊT"
echo "=========================================="
echo ""
echo "📋 Données attendues par le notebook :"
echo "   ./table_gse154918_hlty_vs_sepsP.csv"
echo "   ./DEG_table_gse154918_hlty_vs_sepsP.csv"
echo ""
echo "📚 Packages R disponibles :"
echo "   tidyverse · tidymodels · glmnet · ranger · pheatmap · broom"
echo ""
echo "🚀 JupyterLab démarre sur le port 8888..."
echo "=========================================="
echo ""

# ============================================================================
# DÉMARRAGE JUPYTER LAB
# ============================================================================

cd /root

exec jupyter lab \
    --allow-root \
    --no-browser \
    --ip="0.0.0.0" \
    --port=8888 \
    --IdentityProvider.token='' \
    --ServerApp.password='' \
    --ServerApp.shutdown_no_activity_timeout=1200 \
    --MappingKernelManager.cull_idle_timeout=1200 \
    --TerminalManager.cull_inactive_timeout=1200
