terraform {
  required_providers {
    coder = {
      source = "coder/coder"
    }
  }
}

resource "coder_agent" "main" {
  os   = "linux"
  arch = "amd64"

  # Script de démarrage - Version ultra-fiable
  startup_script = <<-EOT
#!/bin/bash
set -e  # Arrêter en cas d'erreur

echo "=== [STARTUP] Début du script ==="

# 1. Docker : installation si nécessaire
if ! command -v docker >/dev/null 2>&1; then
  echo "=== [DOCKER] Installation en cours ==="
  curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
  sudo sh /tmp/get-docker.sh
  echo "=== [DOCKER] Installation terminée ==="
fi

# 2. Ajouter l'utilisateur au groupe docker
if ! groups coder | grep -q docker; then
  echo "=== [GROUP] Ajout de coder au groupe docker ==="
  sudo usermod -aG docker coder
fi

# 3. Docker Compose : installation si nécessaire  
if ! command -v docker compose >/dev/null 2>&1; then
  echo "=== [COMPOSE] Installation en cours ==="
  sudo apt-get update -qq >/dev/null
  sudo apt-get install -y -qq docker-compose-plugin >/dev/null
  echo "=== [COMPOSE] Installation terminée ==="
fi

# 4. Copier le sujet du TP
if [ ! -d "/home/coder/tp-docker" ]; then
  echo "=== [TP] Copie du dossier skeleton ==="
  cp -r /home/coder/tp-skeleton /home/coder/tp-docker
  chown -R coder:coder /home/coder/tp-docker
  echo "=== [TP] Copie terminée ==="
fi

# 5. Lancer docker compose EN ARRIÈRE-PLAN (non-bloquant)
echo "=== [COMPOSE] Lancement en arrière-plan ==="
cd /home/coder/tp-docker
sudo -u coder docker compose up -d >/tmp/compose.log 2>&1 &
echo "=== [COMPOSE] Lancé en PID $! ==="

# 6. Fin du script - CRUCIAL : doit se terminer rapidement
echo "=== [STARTUP] Script terminé avec succès ==="
exit 0
  EOT
}

resource "coder_app" "web" {
  agent_id     = coder_agent.main.id
  slug         = "web-app"
  display_name = "Site Web (80)"
  url          = "http://localhost:80"
  icon         = "/icon/web.svg"
  share        = "owner"
}

resource "coder_app" "phpmyadmin" {
  agent_id     = coder_agent.main.id
  slug         = "db-admin"
  display_name = "Gestion BDD (8080)"
  url          = "http://localhost:8080"
  icon         = "/icon/database.svg"
  share        = "owner"
  order        = 2
}
