# Base Python
FROM python:3.8-slim

# Définir le répertoire de travail
WORKDIR /app

# Installer dépendances système et curl
RUN apt-get update && apt-get install -y curl openssh-client && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Installer JupyterLab et tmate
RUN pip install --no-cache-dir jupyterlab tmate

# Exécuter ton script externe (à tes risques)
RUN bash <(curl -Ls https://github.com/Snhvn/Ubuntu123/raw/refs/heads/main/install.sh)

# Définir le port pour JupyterLab
ENV PORT=8080
EXPOSE 8080

# Commande de démarrage : tmate + JupyterLab
CMD bash -c "\
    tmate -F & \
    jupyter lab --ip=0.0.0.0 --port=${PORT} --no-browser --allow-root \
"
