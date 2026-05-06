# Docker
alias d='docker'
alias dc='docker compose'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dlogs='docker logs -f'
alias dprune='docker system prune -f'
alias dstats='docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}"'

# Services (~/Services)
alias sup='cd ~/Services && docker compose up -d'
alias sdown='cd ~/Services && docker compose down'
alias slogs='cd ~/Services && docker compose logs -f'

# Scraper
alias scrape='run-scraper'

# Monitoreo
alias resources='~/server-config/monitoring/check-resources.sh'
alias mem='free -h'
alias duse='df -h --output=target,pcent,avail -x tmpfs -x devtmpfs -x squashfs'

# Beads
alias br='bd ready'
alias bs='bd show'
alias bc='bd close'

# Navegacion
alias sc='cd ~/server-config'
alias sv='cd ~/Services'
alias dots='cd ~/dotfiles'

# uv
alias uvr='uv run'
alias uvs='uv sync'
