# ============================================================================
# Dockerfile — TP IA & Cell Biology (GSE154918)
# Environnement R + JupyterLab via conda-forge
# Packages : tidyverse, tidymodels, glmnet, ranger, pheatmap, broom
#Auteur: Marwa ZIDI
# ============================================================================

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/opt/conda/bin:$PATH"

# ============================================================================
# 1. OUTILS SYSTÈME DE BASE
# ============================================================================
RUN apt-get update && apt-get install -y \
    wget curl git unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# ============================================================================
# 2. INSTALLATION DE MINIFORGE (conda-forge par défaut)
# ============================================================================
RUN wget -qO /tmp/miniforge.sh \
        "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh" \
 && bash /tmp/miniforge.sh -b -p /opt/conda \
 && rm /tmp/miniforge.sh \
 && conda clean -afy

# ============================================================================
# 3. INSTALLATION R + JUPYTER + PACKAGES VIA CONDA-FORGE
# ============================================================================
RUN conda install -y -c conda-forge \
    r-base \
    r-irkernel \
    jupyterlab \
    notebook \
    jupyter_client \
    r-tidyverse \
    r-tidymodels \
    r-glmnet \
    r-ranger \
    r-pheatmap \
    r-broom \
 && conda clean -afy

# ============================================================================
# 4. ENREGISTREMENT DU KERNEL R POUR JUPYTER
# ============================================================================
RUN Rscript -e "IRkernel::installspec(user = FALSE)"

# ============================================================================
# 5. TÉLÉCHARGEMENT ET EXTRACTION DES DONNÉES
# ============================================================================
RUN mkdir -p /root/data \
 && cd /root/data \
 && wget -qO - "https://filesender.renater.fr/download.php?token=a7e59d7c-ffd7-46c8-9111-604d8b3daa03&files_ids=68943472" \
 | tar -xv

# ============================================================================
# 6. RÉPERTOIRES DE TRAVAIL
# ============================================================================
RUN mkdir -p /root/notebooks /root/results

# ============================================================================
# 7. COPIE DU WRAPPER
# ============================================================================
COPY wrapper_script.sh /usr/local/lib/wrapper_script.sh
RUN chmod +x /usr/local/lib/wrapper_script.sh

# ============================================================================
# 8. CONFIGURATION FINALE
# ============================================================================
WORKDIR /root
EXPOSE 8888

ENTRYPOINT ["/bin/bash", "/usr/local/lib/wrapper_script.sh"]
