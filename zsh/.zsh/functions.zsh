dexec() { docker exec -it "$1" "${2:-bash}"; }

dtail() { docker logs --tail="${2:-100}" -f "$1"; }

dmem() { docker stats --no-stream --format "{{.Name}}: {{.MemUsage}}" | sort -k2 -h; }
