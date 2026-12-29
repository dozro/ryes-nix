# disclaimer: ai generated code
service=""
account="${USER:-$(id -un)}"
env_var=""
quiet=0

usage() {
  cat >&2 <<'EOF'
Usage: with-secret -s SERVICE -e ENV_VAR [-a ACCOUNT] [-q] -- CMD [ARGS...]
  -s SERVICE   Keychain service name (required)
  -e ENV_VAR   Target environment variable name (required)
  -a ACCOUNT   Keychain account name (default: current user)
  -q           Suppress error messages
  -h           Show this help
EOF
  exit 2
}

while getopts ":s:e:a:qh" opt; do
  case "$opt" in
    s) service="$OPTARG" ;;
    e) env_var="$OPTARG" ;;
    a) account="$OPTARG" ;;
    q) quiet=1 ;;
    h) usage ;;
    :)
      [[ $quiet -eq 0 ]] && echo "with-secret: -$OPTARG requires an argument" >&2
      exit 2
      ;;
    \?)
      [[ $quiet -eq 0 ]] && echo "with-secret: unknown option -$OPTARG" >&2
      exit 2
      ;;
  esac
done
shift $((OPTIND - 1))

if [[ -z "$service" || -z "$env_var" || $# -eq 0 ]]; then
  usage
fi

if [[ ! "$env_var" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; then
  [[ $quiet -eq 0 ]] && echo "with-secret: invalid env var name: $env_var" >&2
  exit 2
fi

stderr_target="/dev/stderr"
[[ $quiet -eq 1 ]] && stderr_target="/dev/null"

if ! token="$(security find-generic-password -a "$account" -s "$service" -w 2>"$stderr_target")"; then
  [[ $quiet -eq 0 ]] && echo "with-secret: failed to read service '$service' for account '$account'" >&2
  exit 1
fi

exec env "${env_var}=${token}" "$@"
