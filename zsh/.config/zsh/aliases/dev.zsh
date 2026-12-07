los() {
  # `los ./` (or `los .`) opens the session in the current folder instead of ~/.claude
  # `los --cl` / `los --oxy` open it in the cl-current / oxy-current Bitrix mirror (shell stays where it was)
  # `los --react` opens it in the cl-doctor React/FastAPI project
  # `los --kz` opens it in the KZ project
  local args=("$@")
  local base=/Users/unnme/Develop/projects/Work/Bitrix
  local dir=""
  case "$1" in
    --cl)    dir="$base/cl/cl-current" ;;
    --oxy)   dir="$base/oxy/oxy-current" ;;
    --react) dir="/Users/unnme/Develop/projects/Work/cl-doctor" ;;
    --kz)    dir="/Users/unnme/Develop/projects/KZ" ;;
  esac
  if [[ -n "$dir" ]]; then
    args=(--local "${@:2}")
    (builtin cd "$dir" && bun /Users/unnme/.claude/LIFEOS/TOOLS/lifeos.ts -s /Users/unnme/.claude/LIFEOS/LIFEOS_SYSTEM_PROMPT.md "${args[@]}")
    return
  fi
  if [[ "$1" == "./" || "$1" == "." ]]; then
    args=(--local "${@:2}")
  fi
  bun /Users/unnme/.claude/LIFEOS/TOOLS/lifeos.ts -s /Users/unnme/.claude/LIFEOS/LIFEOS_SYSTEM_PROMPT.md "${args[@]}"
}
